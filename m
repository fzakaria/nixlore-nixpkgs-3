From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apacheHttpd: 2.4.33 -> 2.4.34
Date: Thu, 19 Jul 2018 00:40:50 +0000
Message-ID: <43788.c406117364@nixpkgs.nixlore.dev>
In-Reply-To: <43788@nixpkgs.nixlore.dev>
References: <43788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43788#issuecomment-406117364
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43788&attempt_id=215721ca-e84b-4f68-a4e6-702d5aecf7d8)

Attempted: apacheHttpd

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/c1p77lla4yc7pqvjwya05zz2kdm4lijj-apache-httpd-2.4.34-man
gzipping man pages under /nix/store/c1p77lla4yc7pqvjwya05zz2kdm4lijj-apache-httpd-2.4.34-man/share/man/
strip is /nix/store/7iyn7gn33i7xxjgmwf25k20246y6nd9d-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/c1p77lla4yc7pqvjwya05zz2kdm4lijj-apache-httpd-2.4.34-man
checking for references to /build in /nix/store/c1p77lla4yc7pqvjwya05zz2kdm4lijj-apache-httpd-2.4.34-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/4l35gcb787hd8p5214bjcvxicbl5bdsj-apache-httpd-2.4.34-doc
strip is /nix/store/7iyn7gn33i7xxjgmwf25k20246y6nd9d-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/4l35gcb787hd8p5214bjcvxicbl5bdsj-apache-httpd-2.4.34-doc
checking for references to /build in /nix/store/4l35gcb787hd8p5214bjcvxicbl5bdsj-apache-httpd-2.4.34-doc...
/nix/store/7l59sk2wm7d67mx80z522ssivbdgp4r3-apache-httpd-2.4.34
```
