From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupg: 2.2.5 -> 2.2.6
Date: Mon, 16 Apr 2018 10:41:28 +0000
Message-ID: <38992.c381557190@nixpkgs.nixlore.dev>
In-Reply-To: <38992@nixpkgs.nixlore.dev>
References: <38992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38992#issuecomment-381557190
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38992&attempt_id=63d1c799-29a1-42ac-96c1-1c269ad22bce)

Attempted: gnupg

Partial log (click to expand)
```
shrinking /nix/store/kasm2awxhvp1b2c6b8h4gm6v51ny1a4n-gnupg-2.2.6/bin/kbxutil
gzipping man pages under /nix/store/kasm2awxhvp1b2c6b8h4gm6v51ny1a4n-gnupg-2.2.6/share/man/
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kasm2awxhvp1b2c6b8h4gm6v51ny1a4n-gnupg-2.2.6/lib  /nix/store/kasm2awxhvp1b2c6b8h4gm6v51ny1a4n-gnupg-2.2.6/libexec  /nix/store/kasm2awxhvp1b2c6b8h4gm6v51ny1a4n-gnupg-2.2.6/bin  /nix/store/kasm2awxhvp1b2c6b8h4gm6v51ny1a4n-gnupg-2.2.6/sbin
patching script interpreter paths in /nix/store/kasm2awxhvp1b2c6b8h4gm6v51ny1a4n-gnupg-2.2.6
/nix/store/kasm2awxhvp1b2c6b8h4gm6v51ny1a4n-gnupg-2.2.6/sbin/applygnupgdefaults: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
/nix/store/kasm2awxhvp1b2c6b8h4gm6v51ny1a4n-gnupg-2.2.6/sbin/addgnupghome: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/kasm2awxhvp1b2c6b8h4gm6v51ny1a4n-gnupg-2.2.6...
moving /nix/store/kasm2awxhvp1b2c6b8h4gm6v51ny1a4n-gnupg-2.2.6/sbin/* to /nix/store/kasm2awxhvp1b2c6b8h4gm6v51ny1a4n-gnupg-2.2.6/bin
/nix/store/kasm2awxhvp1b2c6b8h4gm6v51ny1a4n-gnupg-2.2.6
```
