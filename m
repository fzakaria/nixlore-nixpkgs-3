From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxml2: add enableStatic argument
Date: Fri, 22 Jun 2018 16:22:12 +0000
Message-ID: <42380.c399499421@nixpkgs.nixlore.dev>
In-Reply-To: <42380@nixpkgs.nixlore.dev>
References: <42380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42380#issuecomment-399499421
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42380&attempt_id=37a72845-e6df-4a4f-a4c4-92d1ba3d5f21)

Attempted: libxml2Static

Partial log (click to expand)
```
strip is /nix/store/min150lkigznaayzpwvf8d4jdl1dqvx6-binutils-2.30/bin/strip
Moving /nix/store/zf7fhr3jib8g3jy2vwkxk7d6jh0f9vhy-libxml2-2.9.8-bin/bin/xml2-config to /nix/store/14n9ywkwm1k3bd31c59ck8nax66by5h1-libxml2-2.9.8-dev/bin/xml2-config
rmdir: failed to remove '/nix/store/zf7fhr3jib8g3jy2vwkxk7d6jh0f9vhy-libxml2-2.9.8-bin/bin': Directory not empty
Moving /nix/store/q1w8gd9kyz4rw17580gv2bxa24866bm3-libxml2-2.9.8/lib/xml2Conf.sh to /nix/store/14n9ywkwm1k3bd31c59ck8nax66by5h1-libxml2-2.9.8-dev/lib/xml2Conf.sh
rmdir: failed to remove '/nix/store/q1w8gd9kyz4rw17580gv2bxa24866bm3-libxml2-2.9.8/lib': Directory not empty
Moving /nix/store/6aycjaz1yh4v17z2gn522dwqg861n4yw-libxml2-2.9.8-man/share/man/man1 to /nix/store/zf7fhr3jib8g3jy2vwkxk7d6jh0f9vhy-libxml2-2.9.8-bin/share/man/man1
rmdir: failed to remove '/nix/store/6aycjaz1yh4v17z2gn522dwqg861n4yw-libxml2-2.9.8-man/share/man': Directory not empty
Moving /nix/store/q1w8gd9kyz4rw17580gv2bxa24866bm3-libxml2-2.9.8/lib/libxml2.a to /nix/store/hswwq0im1v9m2fk4h41c4q9km9iwhrvy-libxml2-2.9.8-static/lib/libxml2.a
rmdir: failed to remove '/nix/store/q1w8gd9kyz4rw17580gv2bxa24866bm3-libxml2-2.9.8/lib': Directory not empty
/nix/store/zf7fhr3jib8g3jy2vwkxk7d6jh0f9vhy-libxml2-2.9.8-bin
```
