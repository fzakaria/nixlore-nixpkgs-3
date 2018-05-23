From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sqlite{,-analyzer}: use the same src
Date: Wed, 23 May 2018 09:29:00 +0000
Message-ID: <40945.c391282973@nixpkgs.nixlore.dev>
In-Reply-To: <40945@nixpkgs.nixlore.dev>
References: <40945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40945#issuecomment-391282973
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40945&attempt_id=8ca63760-480e-44c4-b29b-a3a41f225a7d)

Attempted: sqlite, sqlite-analyzer

Partial log (click to expand)
```
separating debug info from /nix/store/gyfjjv55dmvn2ccpiwz6pzm2dwzw72k3-sqlite-3.23.1/lib/libsqlite3.so.0.8.6 (build ID 1bb9d21e224752051b21895f5ee866490d44af2d)
shrinking RPATHs of ELF executables and libraries in /nix/store/gyfjjv55dmvn2ccpiwz6pzm2dwzw72k3-sqlite-3.23.1
shrinking /nix/store/gyfjjv55dmvn2ccpiwz6pzm2dwzw72k3-sqlite-3.23.1/lib/libsqlite3.so.0.8.6
patching script interpreter paths in /nix/store/gyfjjv55dmvn2ccpiwz6pzm2dwzw72k3-sqlite-3.23.1
checking for references to /build in /nix/store/gyfjjv55dmvn2ccpiwz6pzm2dwzw72k3-sqlite-3.23.1...
shrinking RPATHs of ELF executables and libraries in /nix/store/6vz4kn1wfjlaa37dmq83zvf7s1ra5d8b-sqlite-3.23.1-debug
patching script interpreter paths in /nix/store/6vz4kn1wfjlaa37dmq83zvf7s1ra5d8b-sqlite-3.23.1-debug
checking for references to /build in /nix/store/6vz4kn1wfjlaa37dmq83zvf7s1ra5d8b-sqlite-3.23.1-debug...
/nix/store/z1l5bbkw0xlzlm6n7sdfbf727j598sgq-sqlite-3.23.1-bin
/nix/store/2f8kngy86mj98jzxfkj4811yjz4z07js-sqlite-analyzer-3.23.1
```
