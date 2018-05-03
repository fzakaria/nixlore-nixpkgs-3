From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] altcoins.bitcoin-abc: 0.17.0 -> 0.17.1
Date: Thu, 03 May 2018 02:24:31 +0000
Message-ID: <39899.c386176107@nixpkgs.nixlore.dev>
In-Reply-To: <39899@nixpkgs.nixlore.dev>
References: <39899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39899#issuecomment-386176107
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39899&attempt_id=3aa597ed-2d7c-4545-a6a6-7f8e7952bc73)

Attempted: altcoins.bitcoin-abc

Partial log (click to expand)
```
    std::array<const std::string *, 3> networks = {&CBaseChainParams::MAIN,
                                                   ^~~~~~~~~~~~~~~~~~~~~~~~
                                                   {
1 warning generated.
  CXX      qt/libbitcoinqt_a-receivecoinsdialog.o
  CXX      qt/libbitcoinqt_a-receiverequestdialog.o
  CXX      qt/libbitcoinqt_a-recentrequeststablemodel.o
  CXX      qt/libbitcoinqt_a-sendcoinsdialog.o
building of '/nix/store/ps4dkkchhc6p9hvafw7lizzb7nfs0swa-bitcoin-abc-0.17.1.drv' timed out after 1800 seconds
error: build of '/nix/store/ps4dkkchhc6p9hvafw7lizzb7nfs0swa-bitcoin-abc-0.17.1.drv' failed
```
