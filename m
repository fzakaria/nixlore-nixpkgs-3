From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-index: 0.1.1 -> 0.1.2
Date: Fri, 12 Oct 2018 02:27:53 +0000
Message-ID: <48226.c429183151@nixpkgs.nixlore.dev>
In-Reply-To: <48226@nixpkgs.nixlore.dev>
References: <48226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48226#issuecomment-429183151
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48226&attempt_id=20fef3fe-5304-4b34-b8a1-614e62d4bd9e)

Attempted: nix-index

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ai675yrvm85lp5vaf2hrpvh4gk2yany9-nix-index-0.1.2
shrinking /nix/store/ai675yrvm85lp5vaf2hrpvh4gk2yany9-nix-index-0.1.2/bin/nix-locate
shrinking /nix/store/ai675yrvm85lp5vaf2hrpvh4gk2yany9-nix-index-0.1.2/bin/nix-index
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ai675yrvm85lp5vaf2hrpvh4gk2yany9-nix-index-0.1.2/bin
patching script interpreter paths in /nix/store/ai675yrvm85lp5vaf2hrpvh4gk2yany9-nix-index-0.1.2
/nix/store/ai675yrvm85lp5vaf2hrpvh4gk2yany9-nix-index-0.1.2/etc/profile.d/command-not-found.sh: interpreter directive changed from "/bin/sh" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/ai675yrvm85lp5vaf2hrpvh4gk2yany9-nix-index-0.1.2...
/nix/store/ai675yrvm85lp5vaf2hrpvh4gk2yany9-nix-index-0.1.2
```
