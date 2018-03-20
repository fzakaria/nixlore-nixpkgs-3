From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apacheHttpd: 2.4.29 -> 2.4.32
Date: Tue, 20 Mar 2018 04:37:09 +0000
Message-ID: <37406.c374471915@nixpkgs.nixlore.dev>
In-Reply-To: <37406@nixpkgs.nixlore.dev>
References: <37406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37406#issuecomment-374471915
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37406&attempt_id=d990ca43-fa3c-4e4e-9f95-e0403e7d6c1f)

Attempted: apacheHttpd

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/586c4l2q3882xgalyadgjjn51nr99kpp-apache-httpd-2.4.32-man
gzipping man pages under /nix/store/586c4l2q3882xgalyadgjjn51nr99kpp-apache-httpd-2.4.32-man/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/586c4l2q3882xgalyadgjjn51nr99kpp-apache-httpd-2.4.32-man
checking for references to /build in /nix/store/586c4l2q3882xgalyadgjjn51nr99kpp-apache-httpd-2.4.32-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/qxrsmhzdn8jlmpjm7gzfx4zhh2i3x6as-apache-httpd-2.4.32-doc
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/qxrsmhzdn8jlmpjm7gzfx4zhh2i3x6as-apache-httpd-2.4.32-doc
checking for references to /build in /nix/store/qxrsmhzdn8jlmpjm7gzfx4zhh2i3x6as-apache-httpd-2.4.32-doc...
/nix/store/yq7g99yj5sr1lxx1z0lijamgdpncmmgj-apache-httpd-2.4.32
```
