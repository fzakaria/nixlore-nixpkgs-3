From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluez: 5.48 -> 5.50
Date: Sun, 02 Sep 2018 13:24:31 +0000
Message-ID: <45901.c417930674@nixpkgs.nixlore.dev>
In-Reply-To: <45901@nixpkgs.nixlore.dev>
References: <45901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45901#issuecomment-417930674
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45901&attempt_id=da984306-e5ec-492d-ab9f-99528a909968)

Attempted: networkmanager, blueman, bluez-tools, obexd, obexftp, bluedevil

The following builds were skipped because they don't evaluate on aarch64-linux: obex-data-server

Partial log (click to expand)
```
strip is /nix/store/hy39vplmzpwckvzxgyhr54dwz0mnfv2p-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/kkckjbfs4gpz15xgjlmmyc5r7gv0n330-network-manager-1.10.2-dev/lib
patching script interpreter paths in /nix/store/kkckjbfs4gpz15xgjlmmyc5r7gv0n330-network-manager-1.10.2-dev
checking for references to /build in /nix/store/kkckjbfs4gpz15xgjlmmyc5r7gv0n330-network-manager-1.10.2-dev...
/nix/store/i9qi7djrlhsayrq2agab4187nf40a3zi-network-manager-1.10.2
/nix/store/4hw6d1aps73ig4xb4hbxwk9qb4h7rzs1-blueman-2.0.5
/nix/store/naz6m8x1k97xi0hbp4by6pv23fkc6s04-bluez-tools-2016-12-12
/nix/store/96y9yghq4fdxlyd0xffkcxmvqkbr0dvv-obexd-0.48
/nix/store/gh3a67qp5ib9ivhn35mz9b6x8wrdslg6-obexftp-0.24
/nix/store/2q4abfw23ymqx73h9cq6v3b40f9ykndi-bluedevil-5.12.6
```
