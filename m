From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] recoll: Add support to build without QT
Date: Thu, 05 Jul 2018 15:54:26 +0000
Message-ID: <42876.c402769445@nixpkgs.nixlore.dev>
In-Reply-To: <42876@nixpkgs.nixlore.dev>
References: <42876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42876#issuecomment-402769445
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42876&attempt_id=b3f4b4db-a43a-44f6-b15f-93714339d010)

Attempted: recoll

Partial log (click to expand)
```
make[2]: Leaving directory '/private/tmp/nix-build-libwpd-0.10.0.drv-0/libwpd-0.10.0'
make[1]: Leaving directory '/private/tmp/nix-build-libwpd-0.10.0.drv-0/libwpd-0.10.0'
glibPreFixupPhase
glibPreFixupPhase
post-installation fixup
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/jjhdwr2jzxswychsyzmg8lgmv6vyr4xv-libwpd-0.10.0/lib  /nix/store/jjhdwr2jzxswychsyzmg8lgmv6vyr4xv-libwpd-0.10.0/bin
patching script interpreter paths in /nix/store/jjhdwr2jzxswychsyzmg8lgmv6vyr4xv-libwpd-0.10.0
cannot build derivation '/nix/store/asjz1klmc5h9clj2acpi47zw5zbv8jm1-recoll-1.23.7.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/asjz1klmc5h9clj2acpi47zw5zbv8jm1-recoll-1.23.7.drv' failed
```
