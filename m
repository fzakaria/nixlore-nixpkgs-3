From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ecm: 6.4.4 -> 7.0.4
Date: Sun, 18 Mar 2018 11:31:52 +0000
Message-ID: <36435.c373990949@nixpkgs.nixlore.dev>
In-Reply-To: <36435@nixpkgs.nixlore.dev>
References: <36435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36435#issuecomment-373990949
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36435&attempt_id=8123da1b-af14-4f45-9f10-e2f2d8856dd1)

Attempted: ecm

Partial log (click to expand)
```
make[1]: Leaving directory '/build/ecm-7.0.4'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qrxgi0rs4q19j40sjkc0gvzvn2w1k91d-ecm-7.0.4
shrinking /nix/store/qrxgi0rs4q19j40sjkc0gvzvn2w1k91d-ecm-7.0.4/bin/ecm
gzipping man pages under /nix/store/qrxgi0rs4q19j40sjkc0gvzvn2w1k91d-ecm-7.0.4/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/qrxgi0rs4q19j40sjkc0gvzvn2w1k91d-ecm-7.0.4/lib  /nix/store/qrxgi0rs4q19j40sjkc0gvzvn2w1k91d-ecm-7.0.4/bin
patching script interpreter paths in /nix/store/qrxgi0rs4q19j40sjkc0gvzvn2w1k91d-ecm-7.0.4
checking for references to /build in /nix/store/qrxgi0rs4q19j40sjkc0gvzvn2w1k91d-ecm-7.0.4...
/nix/store/qrxgi0rs4q19j40sjkc0gvzvn2w1k91d-ecm-7.0.4
```
