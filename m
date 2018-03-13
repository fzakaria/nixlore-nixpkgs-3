From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgksu: fix build
Date: Tue, 13 Mar 2018 22:44:40 +0000
Message-ID: <36940.c372844187@nixpkgs.nixlore.dev>
In-Reply-To: <36940@nixpkgs.nixlore.dev>
References: <36940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36940#issuecomment-372844187
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36940&attempt_id=a0da7a71-fa5a-48dd-85c5-6d11f352e7c0)

Attempted: gksu

Partial log (click to expand)
```
Wrapping program /nix/store/5q2qcm78kdz2z4ww7gz2s381af6z0baj-gksu-2.0.2/bin/gksu
Wrapping program /nix/store/5q2qcm78kdz2z4ww7gz2s381af6z0baj-gksu-2.0.2/bin/gksudo
shrinking RPATHs of ELF executables and libraries in /nix/store/5q2qcm78kdz2z4ww7gz2s381af6z0baj-gksu-2.0.2
shrinking /nix/store/5q2qcm78kdz2z4ww7gz2s381af6z0baj-gksu-2.0.2/bin/.gksu-wrapped
gzipping man pages under /nix/store/5q2qcm78kdz2z4ww7gz2s381af6z0baj-gksu-2.0.2/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/5q2qcm78kdz2z4ww7gz2s381af6z0baj-gksu-2.0.2/bin
patching script interpreter paths in /nix/store/5q2qcm78kdz2z4ww7gz2s381af6z0baj-gksu-2.0.2
checking for references to /build in /nix/store/5q2qcm78kdz2z4ww7gz2s381af6z0baj-gksu-2.0.2...
/nix/store/5q2qcm78kdz2z4ww7gz2s381af6z0baj-gksu-2.0.2
```
