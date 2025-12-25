@echo off
:: PHASE 1: Chain Initialization [cite: 3, 4]
echo Initializing BIS-Chain...
multichain-util create bis_chain [cite: 5]
multichaind bis_chain -daemon [cite: 13]
timeout /t 5

:: PHASE 2: Minting & Permissions [cite: 2, 67]
echo Granting Issuer Permissions...
multichain-cli bis_chain grant 1GWv5g2PYdpvMsNKyjoMtKJgEeac2fG5ZospFk send,receive [cite: 68, 69]

echo Creating Burner Wallet... [cite: 71, 72]
multichain-cli bis_chain grant 1A93zjbR81mjfz2j5nf2C4yrdmR59rbd4RnUG5 connect,receive [cite: 78, 83]

echo Issuing RBT Assets... [cite: 89]
multichain-cli bis_chain issue 1GWv5g2PYdpvMsNKyjoMtKJgEeac2fG5ZospFk "USD-RBT" 1000000000 0.01 [cite: 90, 92]
multichain-cli bis_chain issue 1GWv5g2PYdpvMsNKyjoMtKJgEeac2fG5ZospFk "EUR-RBT" 1000000000 0.01 [cite: 91, 94]

:: PHASE 3: Node Connectivity [cite: 111, 134]
echo Setting up Regional Nodes...
mkdir sbp_node [cite: 112]
mkdir ecb_node [cite: 135]
:: Nodes connect using the seed address [cite: 18, 21]
start multichaind bis_chain@192.168.100.51:6829 -port=1025 -rpcport=1024 -datadir=./sbp_node -daemon [cite: 128]
start multichaind bis_chain@192.168.100.51:6829 -port=1027 -rpcport=1026 -datadir=./ecb_node -daemon [cite: 143]