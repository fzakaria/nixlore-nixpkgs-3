From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doit: 0.31.0 -> 0.31.1
Date: Sat, 31 Mar 2018 19:52:14 +0000
Message-ID: <38247.c377718778@nixpkgs.nixlore.dev>
In-Reply-To: <38247@nixpkgs.nixlore.dev>
References: <38247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38247#issuecomment-377718778
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38247&attempt_id=693b17fb-4fc1-4734-a9dd-ef449782a5d2)

Attempted: doit

Partial log (click to expand)
```
Successfully installed doit-0.31.1
/build/doit-0.31.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xgn48w19lgr8xnijgqcx91389b5hldv2-doit-0.31.1
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/xgn48w19lgr8xnijgqcx91389b5hldv2-doit-0.31.1/lib  /nix/store/xgn48w19lgr8xnijgqcx91389b5hldv2-doit-0.31.1/bin
patching script interpreter paths in /nix/store/xgn48w19lgr8xnijgqcx91389b5hldv2-doit-0.31.1
checking for references to /build in /nix/store/xgn48w19lgr8xnijgqcx91389b5hldv2-doit-0.31.1...
wrapping `/nix/store/xgn48w19lgr8xnijgqcx91389b5hldv2-doit-0.31.1/bin/doit'...
/nix/store/xgn48w19lgr8xnijgqcx91389b5hldv2-doit-0.31.1
```
