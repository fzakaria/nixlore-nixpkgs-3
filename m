From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-index: fix darwin build
Date: Fri, 12 Oct 2018 17:28:48 +0000
Message-ID: <48276.c429400895@nixpkgs.nixlore.dev>
In-Reply-To: <48276@nixpkgs.nixlore.dev>
References: <48276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48276#issuecomment-429400895
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48276&attempt_id=9e989861-a8a6-4ede-85fc-7fc1d4214c57)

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
