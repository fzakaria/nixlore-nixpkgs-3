From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pshs: 0.3.1 -> 0.3.2
Date: Wed, 28 Feb 2018 13:15:34 +0000
Message-ID: <35977.c369235530@nixpkgs.nixlore.dev>
In-Reply-To: <35977@nixpkgs.nixlore.dev>
References: <35977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35977#issuecomment-369235530
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35977&attempt_id=55d617ee-a9d6-46c1-9a0c-473b539d3950)

Partial log (click to expand)
```
make[1]: Nothing to be done for 'install-data-am'.
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/b3j6jzcjz2zvjm6knjrzyyypipw424kj-pshs-0.3.2
shrinking /nix/store/b3j6jzcjz2zvjm6knjrzyyypipw424kj-pshs-0.3.2/bin/pshs
strip is /nix/store/viv0il4zpdqj4p7yamwbmn2k9pb8dcnv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/b3j6jzcjz2zvjm6knjrzyyypipw424kj-pshs-0.3.2/bin
patching script interpreter paths in /nix/store/b3j6jzcjz2zvjm6knjrzyyypipw424kj-pshs-0.3.2
checking for references to /build in /nix/store/b3j6jzcjz2zvjm6knjrzyyypipw424kj-pshs-0.3.2...
/nix/store/b3j6jzcjz2zvjm6knjrzyyypipw424kj-pshs-0.3.2
```
