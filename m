From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lilv: 0.24.2 -> 0.24.4
Date: Wed, 22 Aug 2018 10:21:22 +0000
Message-ID: <44743.c414985373@nixpkgs.nixlore.dev>
In-Reply-To: <44743@nixpkgs.nixlore.dev>
References: <44743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44743#issuecomment-414985373
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44743&attempt_id=89c91511-6ea9-4719-913f-cb9a4d937b5a)

Attempted: lilv

Partial log (click to expand)
```
shrinking /nix/store/kpjiqxspnhdgj0r8hc0dax9h9q0a636q-lilv-0.24.4/bin/lv2ls
shrinking /nix/store/kpjiqxspnhdgj0r8hc0dax9h9q0a636q-lilv-0.24.4/bin/lv2info
shrinking /nix/store/kpjiqxspnhdgj0r8hc0dax9h9q0a636q-lilv-0.24.4/bin/lilv-bench
shrinking /nix/store/kpjiqxspnhdgj0r8hc0dax9h9q0a636q-lilv-0.24.4/lib/liblilv-0.so.0.24.4
gzipping man pages under /nix/store/kpjiqxspnhdgj0r8hc0dax9h9q0a636q-lilv-0.24.4/share/man/
/nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip is /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip
stripping (with command /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip and flags -S) in /nix/store/kpjiqxspnhdgj0r8hc0dax9h9q0a636q-lilv-0.24.4/lib  /nix/store/kpjiqxspnhdgj0r8hc0dax9h9q0a636q-lilv-0.24.4/bin
patching script interpreter paths in /nix/store/kpjiqxspnhdgj0r8hc0dax9h9q0a636q-lilv-0.24.4
checking for references to /build in /nix/store/kpjiqxspnhdgj0r8hc0dax9h9q0a636q-lilv-0.24.4...
/nix/store/kpjiqxspnhdgj0r8hc0dax9h9q0a636q-lilv-0.24.4
```
