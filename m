From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.09] apacheHttpd: 2.4.34 -> 2.4.35
Date: Thu, 11 Oct 2018 21:46:40 +0000
Message-ID: <48237.c429130134@nixpkgs.nixlore.dev>
In-Reply-To: <48237@nixpkgs.nixlore.dev>
References: <48237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48237#issuecomment-429130134
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48237&attempt_id=5f5879d2-5344-4a75-96ae-b0f2c04c46ce)

Attempted: apacheHttpd

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/zyb8a08ffg99ifrvagbh357qls50dbw5-apache-httpd-2.4.35-man
gzipping man pages under /nix/store/zyb8a08ffg99ifrvagbh357qls50dbw5-apache-httpd-2.4.35-man/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/zyb8a08ffg99ifrvagbh357qls50dbw5-apache-httpd-2.4.35-man
checking for references to /build in /nix/store/zyb8a08ffg99ifrvagbh357qls50dbw5-apache-httpd-2.4.35-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/v3i3nh8pg93vqc4g3v6bx0c0cjla3h53-apache-httpd-2.4.35-doc
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/v3i3nh8pg93vqc4g3v6bx0c0cjla3h53-apache-httpd-2.4.35-doc
checking for references to /build in /nix/store/v3i3nh8pg93vqc4g3v6bx0c0cjla3h53-apache-httpd-2.4.35-doc...
/nix/store/rlbixdsb1ba5h2fdyrn6wlmg96zgl9jb-apache-httpd-2.4.35
```
