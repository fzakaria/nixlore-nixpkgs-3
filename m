From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shc: 3.9.3 -> 3.9.6
Date: Wed, 28 Feb 2018 04:08:15 +0000
Message-ID: <36020.c369115215@nixpkgs.nixlore.dev>
In-Reply-To: <36020@nixpkgs.nixlore.dev>
References: <36020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36020#issuecomment-369115215
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36020&attempt_id=83f784b7-3bca-4827-816e-16324d34ca84)

Partial log (click to expand)
```
make[1]: Leaving directory '/tmp/nix-build-shc-3.9.6.drv-0/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9gwfzrfmah4n4lf69anhqgxrj0p9f77l-shc-3.9.6
shrinking /nix/store/9gwfzrfmah4n4lf69anhqgxrj0p9f77l-shc-3.9.6/bin/shc
gzipping man pages under /nix/store/9gwfzrfmah4n4lf69anhqgxrj0p9f77l-shc-3.9.6/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/9gwfzrfmah4n4lf69anhqgxrj0p9f77l-shc-3.9.6/bin 
patching script interpreter paths in /nix/store/9gwfzrfmah4n4lf69anhqgxrj0p9f77l-shc-3.9.6
checking for references to /tmp/nix-build-shc-3.9.6.drv-0 in /nix/store/9gwfzrfmah4n4lf69anhqgxrj0p9f77l-shc-3.9.6...
/nix/store/9gwfzrfmah4n4lf69anhqgxrj0p9f77l-shc-3.9.6
```
