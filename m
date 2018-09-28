From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.LinuxDesktopFiles: init at 0.25
Date: Fri, 28 Sep 2018 14:16:40 +0000
Message-ID: <47480.c425449817@nixpkgs.nixlore.dev>
In-Reply-To: <47480@nixpkgs.nixlore.dev>
References: <47480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47480#issuecomment-425449817
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47480&attempt_id=196f88ac-c9e5-4860-a2bf-fd3d9e8d46e6)

Attempted: perlPackages.LinuxDesktopFiles

Partial log (click to expand)
```
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/g6afl3pmw7cwlazg8kqs07p0zz1awy6z-perl5.28.0-Linux-DesktopFiles-0.25/lib
patching script interpreter paths in /nix/store/g6afl3pmw7cwlazg8kqs07p0zz1awy6z-perl5.28.0-Linux-DesktopFiles-0.25
checking for references to /build in /nix/store/g6afl3pmw7cwlazg8kqs07p0zz1awy6z-perl5.28.0-Linux-DesktopFiles-0.25...
shrinking RPATHs of ELF executables and libraries in /nix/store/w0w3n24mf10ri8ql8il42xl7b1lvrsv9-perl5.28.0-Linux-DesktopFiles-0.25-devdoc
gzipping man pages under /nix/store/w0w3n24mf10ri8ql8il42xl7b1lvrsv9-perl5.28.0-Linux-DesktopFiles-0.25-devdoc/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/w0w3n24mf10ri8ql8il42xl7b1lvrsv9-perl5.28.0-Linux-DesktopFiles-0.25-devdoc
checking for references to /build in /nix/store/w0w3n24mf10ri8ql8il42xl7b1lvrsv9-perl5.28.0-Linux-DesktopFiles-0.25-devdoc...
/nix/store/g6afl3pmw7cwlazg8kqs07p0zz1awy6z-perl5.28.0-Linux-DesktopFiles-0.25
```
