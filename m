From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] varnish6: 6.0.0 -> 6.0.1
Date: Thu, 06 Sep 2018 17:31:45 +0000
Message-ID: <46170.c419177743@nixpkgs.nixlore.dev>
In-Reply-To: <46170@nixpkgs.nixlore.dev>
References: <46170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46170#issuecomment-419177743
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46170&attempt_id=d8693e27-9667-4fa7-b3c0-6be373756edd)

Attempted: varnish6

Partial log (click to expand)
```
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7irsf53l2hiprhh7yziwrw2jfv2aj18b-varnish-6.0.1-dev/lib
patching script interpreter paths in /nix/store/7irsf53l2hiprhh7yziwrw2jfv2aj18b-varnish-6.0.1-dev
checking for references to /build in /nix/store/7irsf53l2hiprhh7yziwrw2jfv2aj18b-varnish-6.0.1-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/mkn39v7g31rd78ki4h5m6hksnipgyb5r-varnish-6.0.1-man
gzipping man pages under /nix/store/mkn39v7g31rd78ki4h5m6hksnipgyb5r-varnish-6.0.1-man/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/mkn39v7g31rd78ki4h5m6hksnipgyb5r-varnish-6.0.1-man
checking for references to /build in /nix/store/mkn39v7g31rd78ki4h5m6hksnipgyb5r-varnish-6.0.1-man...
/nix/store/g8jnc2l3yfv2rc304j2d0079kk86g67p-varnish-6.0.1
```
