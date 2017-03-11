From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Electrum 2 8
Date: Sat, 11 Mar 2017 15:21:40 +0000
Message-ID: <23751.c285873471@nixpkgs.nixlore.dev>
In-Reply-To: <23751@nixpkgs.nixlore.dev>
References: <23751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23751#issuecomment-285873471
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It can't open my wallet file, but other that, it works.
```
Traceback (most recent call last):
  File "/nix/store/bcqgm3iak715kqpz1hkz1p2g44hg1g93-electrum-2.8.0/lib/python2.7/site-packages/electrum_gui/qt/__init__.py", line 157, in start_new_window
    wallet = self.daemon.load_wallet(path, None)
  File "/nix/store/bcqgm3iak715kqpz1hkz1p2g44hg1g93-electrum-2.8.0/lib/python2.7/site-packages/electrum/daemon.py", line 220, in load_wallet
    wallet = Wallet(storage)
  File "/nix/store/bcqgm3iak715kqpz1hkz1p2g44hg1g93-electrum-2.8.0/lib/python2.7/site-packages/electrum/wallet.py", line 1751, in __new__
    wallet = WalletClass(storage)
  File "/nix/store/bcqgm3iak715kqpz1hkz1p2g44hg1g93-electrum-2.8.0/lib/python2.7/site-packages/electrum/wallet.py", line 1563, in __init__
    Deterministic_Wallet.__init__(self, storage)
  File "/nix/store/bcqgm3iak715kqpz1hkz1p2g44hg1g93-electrum-2.8.0/lib/python2.7/site-packages/electrum/wallet.py", line 1408, in __init__
    Abstract_Wallet.__init__(self, storage)
  File "/nix/store/bcqgm3iak715kqpz1hkz1p2g44hg1g93-electrum-2.8.0/lib/python2.7/site-packages/electrum/wallet.py", line 105, in __init__
    self.load_addresses()
  File "/nix/store/bcqgm3iak715kqpz1hkz1p2g44hg1g93-electrum-2.8.0/lib/python2.7/site-packages/electrum/wallet.py", line 223, in load_addresses
    self.receiving_addresses = d.get('receiving', [])
AttributeError: 'list' object has no attribute 'get'
```
