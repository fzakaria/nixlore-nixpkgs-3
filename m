From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhall: passthru dhall prelude
Date: Mon, 26 Feb 2018 12:20:21 +0000
Message-ID: <35558.c368482868@nixpkgs.nixlore.dev>
In-Reply-To: <35558@nixpkgs.nixlore.dev>
References: <35558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35558#issuecomment-368482868
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35558&attempt_id=eefd47b3-e1c9-4cb7-b4fa-abb4ebc474a2)

Partial log (click to expand)
```
these paths will be fetched (0.11 MiB download, 0.11 MiB unpacked):
  /nix/store/x27dvpcksc20swnxjljr4j286shj4mww-dhall-1.8.2.tar.gz
copying path '/nix/store/x27dvpcksc20swnxjljr4j286shj4mww-dhall-1.8.2.tar.gz' from 'https://cache.nixos.org'...
building '/nix/store/q5figqya7zx6v37qrd6mzzzsm6nvf951-dhall-prelude.drv'...
unpacking sources
unpacking source archive /nix/store/x27dvpcksc20swnxjljr4j286shj4mww-dhall-1.8.2.tar.gz
source root is dhall-1.8.2
setting SOURCE_DATE_EPOCH to timestamp 1513290855 of file dhall-1.8.2/tests/regression/issue164.dhall
installing
/nix/store/5w9xvmlpk49fkw2q1n77iywrnlpqcc2r-dhall-prelude
```
