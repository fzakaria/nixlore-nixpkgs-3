From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinc: 1.0.34 -> 1.0.35, 1.1pre16 -> 1.1pre17 (security update)
Date: Mon, 08 Oct 2018 15:07:59 +0000
Message-ID: <48050.c427871329@nixpkgs.nixlore.dev>
In-Reply-To: <48050@nixpkgs.nixlore.dev>
References: <48050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48050#issuecomment-427871329
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48050&attempt_id=14396459-052c-4554-b4c2-c5ecf0d5b322)

Attempted: tinc, tinc_pre

Partial log (click to expand)
```
gzipping man pages under /nix/store/lk513wl25851f8f1cyf3rp7x6yh0gpa5-tinc-1.1pre17-man/share/man/
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/lk513wl25851f8f1cyf3rp7x6yh0gpa5-tinc-1.1pre17-man
checking for references to /build in /nix/store/lk513wl25851f8f1cyf3rp7x6yh0gpa5-tinc-1.1pre17-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/0q1ff0z6c8pgb3mvvzd8yk8xmsp97p50-tinc-1.1pre17-info
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/0q1ff0z6c8pgb3mvvzd8yk8xmsp97p50-tinc-1.1pre17-info
checking for references to /build in /nix/store/0q1ff0z6c8pgb3mvvzd8yk8xmsp97p50-tinc-1.1pre17-info...
/nix/store/fpiagibzs8pfi4snjvqn0h9fyyw3a1cc-tinc-1.0.35
/nix/store/7k0brbbzz5bg1z15fg07n8ikh7m43j6v-tinc-1.1pre17
```
