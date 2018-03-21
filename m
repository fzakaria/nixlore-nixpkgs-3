From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pan: update 0.139 -> 0.144, fix crash on startup, dep and feature wrangling.
Date: Wed, 21 Mar 2018 13:20:23 +0000
Message-ID: <37561.c374933579@nixpkgs.nixlore.dev>
In-Reply-To: <37561@nixpkgs.nixlore.dev>
References: <37561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37561#issuecomment-374933579
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37561&attempt_id=be35ad8b-9fe1-4b24-95cd-f2f22da13157)

Attempted: pan

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bsi14g1i1kand78c09975rscv161g51s-pan-0.144
shrinking /nix/store/bsi14g1i1kand78c09975rscv161g51s-pan-0.144/bin/.pan-wrapped
gzipping man pages under /nix/store/bsi14g1i1kand78c09975rscv161g51s-pan-0.144/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/bsi14g1i1kand78c09975rscv161g51s-pan-0.144/bin
patching script interpreter paths in /nix/store/bsi14g1i1kand78c09975rscv161g51s-pan-0.144
checking for references to /build in /nix/store/bsi14g1i1kand78c09975rscv161g51s-pan-0.144...
/nix/store/bsi14g1i1kand78c09975rscv161g51s-pan-0.144
```
