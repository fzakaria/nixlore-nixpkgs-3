From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] leocad: 17.07 -> 18.02
Date: Tue, 27 Feb 2018 05:22:57 +0000
Message-ID: <35751.c368751338@nixpkgs.nixlore.dev>
In-Reply-To: <35751@nixpkgs.nixlore.dev>
References: <35751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35751#issuecomment-368751338
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35751&attempt_id=e4c74017-6fda-483d-861a-ade5c3ffb015)

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hcqlkwyiindjgmq9qs7cswbam78iakmy-leocad-18.02
shrinking /nix/store/hcqlkwyiindjgmq9qs7cswbam78iakmy-leocad-18.02/bin/leocad
gzipping man pages under /nix/store/hcqlkwyiindjgmq9qs7cswbam78iakmy-leocad-18.02/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/hcqlkwyiindjgmq9qs7cswbam78iakmy-leocad-18.02/bin 
patching script interpreter paths in /nix/store/hcqlkwyiindjgmq9qs7cswbam78iakmy-leocad-18.02
checking for references to /tmp/nix-build-leocad-18.02.drv-0 in /nix/store/hcqlkwyiindjgmq9qs7cswbam78iakmy-leocad-18.02...
/nix/store/hcqlkwyiindjgmq9qs7cswbam78iakmy-leocad-18.02
```
