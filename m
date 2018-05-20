From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gauche: init at 0.9.5
Date: Sun, 20 May 2018 01:39:35 +0000
Message-ID: <40770.c390451402@nixpkgs.nixlore.dev>
In-Reply-To: <40770@nixpkgs.nixlore.dev>
References: <40770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40770#issuecomment-390451402
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40770&attempt_id=d0da41d4-6aff-4c29-9d50-d7bdd51f0576)

Attempted: gauche

Partial log (click to expand)
```
shrinking /nix/store/37agsvay7z06jk305pqapmb12fywwiwn-gauche-0.9.5/lib/gauche-0.9/0.9.5/aarch64-unknown-linux-gnu/gauche--hook.so
shrinking /nix/store/37agsvay7z06jk305pqapmb12fywwiwn-gauche-0.9.5/lib/gauche-0.9/0.9.5/aarch64-unknown-linux-gnu/gauche--parameter.so
shrinking /nix/store/37agsvay7z06jk305pqapmb12fywwiwn-gauche-0.9.5/lib/gauche-0.9/0.9.5/aarch64-unknown-linux-gnu/gauche--sequence.so
shrinking /nix/store/37agsvay7z06jk305pqapmb12fywwiwn-gauche-0.9.5/lib/gauche-0.9/0.9.5/aarch64-unknown-linux-gnu/gauche--collection.so
gzipping man pages under /nix/store/37agsvay7z06jk305pqapmb12fywwiwn-gauche-0.9.5/share/man/
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/37agsvay7z06jk305pqapmb12fywwiwn-gauche-0.9.5/lib  /nix/store/37agsvay7z06jk305pqapmb12fywwiwn-gauche-0.9.5/bin
patching script interpreter paths in /nix/store/37agsvay7z06jk305pqapmb12fywwiwn-gauche-0.9.5
checking for references to /build in /nix/store/37agsvay7z06jk305pqapmb12fywwiwn-gauche-0.9.5...
/nix/store/37agsvay7z06jk305pqapmb12fywwiwn-gauche-0.9.5
```
