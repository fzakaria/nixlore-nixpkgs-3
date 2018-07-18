From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-index: 0.1.0 -> 0.1.1
Date: Wed, 18 Jul 2018 13:22:13 +0000
Message-ID: <43729.c405928586@nixpkgs.nixlore.dev>
In-Reply-To: <43729@nixpkgs.nixlore.dev>
References: <43729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43729#issuecomment-405928586
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43729&attempt_id=91f7ff34-539b-4e2d-b891-89a7f4ee3dc5)

Attempted: nix-index

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jxyk0874xwrqjbzb234mndcwn6i1xgg8-nix-index-0.1.1
shrinking /nix/store/jxyk0874xwrqjbzb234mndcwn6i1xgg8-nix-index-0.1.1/bin/nix-locate
shrinking /nix/store/jxyk0874xwrqjbzb234mndcwn6i1xgg8-nix-index-0.1.1/bin/nix-index
strip is /nix/store/7iyn7gn33i7xxjgmwf25k20246y6nd9d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jxyk0874xwrqjbzb234mndcwn6i1xgg8-nix-index-0.1.1/bin
patching script interpreter paths in /nix/store/jxyk0874xwrqjbzb234mndcwn6i1xgg8-nix-index-0.1.1
/nix/store/jxyk0874xwrqjbzb234mndcwn6i1xgg8-nix-index-0.1.1/etc/profile.d/command-not-found.sh: interpreter directive changed from "/bin/sh" to "/nix/store/3swzdhnphnbxjcyx2bkk1gh9k8gi3kl6-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/jxyk0874xwrqjbzb234mndcwn6i1xgg8-nix-index-0.1.1...
/nix/store/jxyk0874xwrqjbzb234mndcwn6i1xgg8-nix-index-0.1.1
```
