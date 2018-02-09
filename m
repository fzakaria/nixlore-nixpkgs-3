From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [17.09] virtualbox update for linux 4.15
Date: Fri, 09 Feb 2018 11:53:21 +0000
Message-ID: <34758.c364413970@nixpkgs.nixlore.dev>
In-Reply-To: <34758@nixpkgs.nixlore.dev>
References: <34758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34758#issuecomment-364413970
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34758&attempt_id=7cff15bc-7d04-43aa-a635-88561b273051)

Partial log (click to expand)
```
Updating Autotools / GNU config script to a newer upstream version: ./src/libs/libxml2-2.9.4/config.guess
Updating Autotools / GNU config script to a newer upstream version: ./src/VBox/RDP/client-1.8.3/config.guess
configuring
Checking for environment:
  ** Cannot determine system!
builder for '/nix/store/mmzhybhhngzwq72f5zkdi54zaj2wdbr4-virtualbox-5.1.32.drv' failed with exit code 1
cannot build derivation '/nix/store/sa3in34gg5yllzpi17ll12r3c71pi0ig-virtualbox-modules-5.1.32-4.14.18.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/18r8cficdycp18rkv3vab844p3aamyhw-virtualbox-modules-5.1.32-4.15.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/36sflsv5lcn85r4g4b87r4vb0hccdxnm-virtualbox-modules-5.1.32-4.9.80.drv': 1 dependencies couldn't be built
error: build of '/nix/store/18r8cficdycp18rkv3vab844p3aamyhw-virtualbox-modules-5.1.32-4.15.drv', '/nix/store/36sflsv5lcn85r4g4b87r4vb0hccdxnm-virtualbox-modules-5.1.32-4.9.80.drv', '/nix/store/sa3in34gg5yllzpi17ll12r3c71pi0ig-virtualbox-modules-5.1.32-4.14.18.drv' failed
```
