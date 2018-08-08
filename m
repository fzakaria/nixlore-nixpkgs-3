From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lilv: 0.24.2 -> 0.24.4
Date: Wed, 08 Aug 2018 19:22:16 +0000
Message-ID: <44743.c411522284@nixpkgs.nixlore.dev>
In-Reply-To: <44743@nixpkgs.nixlore.dev>
References: <44743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44743#issuecomment-411522284
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44743&attempt_id=4dc23138-777f-419a-9bc1-27a5b551cab1)

Attempted: lilv

Partial log (click to expand)
```
shrinking /nix/store/2pnb4i4f9qmp4hxnri7xz1dzcgm9sji7-lilv-0.24.4/bin/lv2ls
shrinking /nix/store/2pnb4i4f9qmp4hxnri7xz1dzcgm9sji7-lilv-0.24.4/bin/lv2bench
shrinking /nix/store/2pnb4i4f9qmp4hxnri7xz1dzcgm9sji7-lilv-0.24.4/bin/lilv-bench
shrinking /nix/store/2pnb4i4f9qmp4hxnri7xz1dzcgm9sji7-lilv-0.24.4/lib/liblilv-0.so.0.24.4
gzipping man pages under /nix/store/2pnb4i4f9qmp4hxnri7xz1dzcgm9sji7-lilv-0.24.4/share/man/
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2pnb4i4f9qmp4hxnri7xz1dzcgm9sji7-lilv-0.24.4/lib  /nix/store/2pnb4i4f9qmp4hxnri7xz1dzcgm9sji7-lilv-0.24.4/bin
patching script interpreter paths in /nix/store/2pnb4i4f9qmp4hxnri7xz1dzcgm9sji7-lilv-0.24.4
checking for references to /build in /nix/store/2pnb4i4f9qmp4hxnri7xz1dzcgm9sji7-lilv-0.24.4...
/nix/store/2pnb4i4f9qmp4hxnri7xz1dzcgm9sji7-lilv-0.24.4
```
