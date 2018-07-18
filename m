From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-index: 0.1.0 -> 0.1.1
Date: Wed, 18 Jul 2018 12:58:17 +0000
Message-ID: <43729.c405921230@nixpkgs.nixlore.dev>
In-Reply-To: <43729@nixpkgs.nixlore.dev>
References: <43729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43729#issuecomment-405921230
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43729&attempt_id=50513c7d-6e72-4f22-9862-8b9efd023bc1)

Attempted: nix-index

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zkkcn38m9m75hizzlqyngwnlrb49r96q-nix-index-0.1.1
shrinking /nix/store/zkkcn38m9m75hizzlqyngwnlrb49r96q-nix-index-0.1.1/bin/nix-index
shrinking /nix/store/zkkcn38m9m75hizzlqyngwnlrb49r96q-nix-index-0.1.1/bin/nix-locate
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zkkcn38m9m75hizzlqyngwnlrb49r96q-nix-index-0.1.1/bin
patching script interpreter paths in /nix/store/zkkcn38m9m75hizzlqyngwnlrb49r96q-nix-index-0.1.1
/nix/store/zkkcn38m9m75hizzlqyngwnlrb49r96q-nix-index-0.1.1/etc/profile.d/command-not-found.sh: interpreter directive changed from "/bin/sh" to "/nix/store/z9qg7lpkrajdnlgw5pxp9yx984prl1fi-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/zkkcn38m9m75hizzlqyngwnlrb49r96q-nix-index-0.1.1...
/nix/store/zkkcn38m9m75hizzlqyngwnlrb49r96q-nix-index-0.1.1
```
