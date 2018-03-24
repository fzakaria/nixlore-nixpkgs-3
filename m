From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yoshimi: 1.5.6 -> 1.5.7
Date: Sat, 24 Mar 2018 09:24:28 +0000
Message-ID: <37726.c375859308@nixpkgs.nixlore.dev>
In-Reply-To: <37726@nixpkgs.nixlore.dev>
References: <37726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37726#issuecomment-375859308
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37726&attempt_id=c352ec9f-6cdf-488e-8114-f1127bdefa05)

Attempted: yoshimi

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/k1kcvvngf0kksk4bsmqdxx367yczq0g3-yoshimi-1.5.7
shrinking /nix/store/k1kcvvngf0kksk4bsmqdxx367yczq0g3-yoshimi-1.5.7/lib/lv2/yoshimi.lv2/yoshimi_lv2.so
shrinking /nix/store/k1kcvvngf0kksk4bsmqdxx367yczq0g3-yoshimi-1.5.7/bin/yoshimi
gzipping man pages under /nix/store/k1kcvvngf0kksk4bsmqdxx367yczq0g3-yoshimi-1.5.7/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/k1kcvvngf0kksk4bsmqdxx367yczq0g3-yoshimi-1.5.7/lib  /nix/store/k1kcvvngf0kksk4bsmqdxx367yczq0g3-yoshimi-1.5.7/bin
patching script interpreter paths in /nix/store/k1kcvvngf0kksk4bsmqdxx367yczq0g3-yoshimi-1.5.7
checking for references to /build in /nix/store/k1kcvvngf0kksk4bsmqdxx367yczq0g3-yoshimi-1.5.7...
```
