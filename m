From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pari: 2.9.4 -> 2.9.5
Date: Sun, 20 May 2018 22:20:07 +0000
Message-ID: <40839.c390517212@nixpkgs.nixlore.dev>
In-Reply-To: <40839@nixpkgs.nixlore.dev>
References: <40839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40839#issuecomment-390517212
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40839&attempt_id=af697b9b-ac07-4c53-a1d1-0c4a10cea0be)

Attempted: pari

Partial log (click to expand)
```
shrinking /nix/store/d8076bcbk0klf6sq00jw69diq26nn9gb-pari-2.9.5/bin/gp-2.9
shrinking /nix/store/d8076bcbk0klf6sq00jw69diq26nn9gb-pari-2.9.5/lib/libpari-gmp-tls.so.2.9.5
gzipping man pages under /nix/store/d8076bcbk0klf6sq00jw69diq26nn9gb-pari-2.9.5/share/man/
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/d8076bcbk0klf6sq00jw69diq26nn9gb-pari-2.9.5/lib  /nix/store/d8076bcbk0klf6sq00jw69diq26nn9gb-pari-2.9.5/bin
patching script interpreter paths in /nix/store/d8076bcbk0klf6sq00jw69diq26nn9gb-pari-2.9.5
/nix/store/d8076bcbk0klf6sq00jw69diq26nn9gb-pari-2.9.5/share/pari/misc/xgp: interpreter directive changed from "/bin/sh" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh"
/nix/store/d8076bcbk0klf6sq00jw69diq26nn9gb-pari-2.9.5/share/pari/misc/gpflog: interpreter directive changed from "/bin/sh" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/d8076bcbk0klf6sq00jw69diq26nn9gb-pari-2.9.5...
/nix/store/d8076bcbk0klf6sq00jw69diq26nn9gb-pari-2.9.5
```
