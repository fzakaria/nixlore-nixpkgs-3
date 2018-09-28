From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.LinuxDesktopFiles: init at 0.25
Date: Fri, 28 Sep 2018 14:18:03 +0000
Message-ID: <47480.c425450268@nixpkgs.nixlore.dev>
In-Reply-To: <47480@nixpkgs.nixlore.dev>
References: <47480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47480#issuecomment-425450268
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47480&attempt_id=0b6c27fd-5d20-477f-88b4-c09c9ccb8862)

Attempted: perlPackages.LinuxDesktopFiles

Partial log (click to expand)
```
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/p7akmayh8wmk8ppn8hnbna21x7zp0327-perl5.28.0-Linux-DesktopFiles-0.25/lib
patching script interpreter paths in /nix/store/p7akmayh8wmk8ppn8hnbna21x7zp0327-perl5.28.0-Linux-DesktopFiles-0.25
checking for references to /build in /nix/store/p7akmayh8wmk8ppn8hnbna21x7zp0327-perl5.28.0-Linux-DesktopFiles-0.25...
shrinking RPATHs of ELF executables and libraries in /nix/store/nzzyhh7g7r1qdwvdyqvwd6vac2b190vd-perl5.28.0-Linux-DesktopFiles-0.25-devdoc
gzipping man pages under /nix/store/nzzyhh7g7r1qdwvdyqvwd6vac2b190vd-perl5.28.0-Linux-DesktopFiles-0.25-devdoc/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/nzzyhh7g7r1qdwvdyqvwd6vac2b190vd-perl5.28.0-Linux-DesktopFiles-0.25-devdoc
checking for references to /build in /nix/store/nzzyhh7g7r1qdwvdyqvwd6vac2b190vd-perl5.28.0-Linux-DesktopFiles-0.25-devdoc...
/nix/store/p7akmayh8wmk8ppn8hnbna21x7zp0327-perl5.28.0-Linux-DesktopFiles-0.25
```
