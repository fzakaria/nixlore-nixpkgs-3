From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pmd: 6.2.0 -> 6.3.0
Date: Mon, 07 May 2018 06:02:35 +0000
Message-ID: <40071.c386965627@nixpkgs.nixlore.dev>
In-Reply-To: <40071@nixpkgs.nixlore.dev>
References: <40071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40071#issuecomment-386965627
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40071&attempt_id=70ed584d-6aee-4141-89cb-e22f89a4c15c)

Attempted: pmd

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/12qshljzfqb92vr12gm03p641ljmzasb-pmd-6.3.0
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/12qshljzfqb92vr12gm03p641ljmzasb-pmd-6.3.0/lib  /nix/store/12qshljzfqb92vr12gm03p641ljmzasb-pmd-6.3.0/bin
patching script interpreter paths in /nix/store/12qshljzfqb92vr12gm03p641ljmzasb-pmd-6.3.0
/nix/store/12qshljzfqb92vr12gm03p641ljmzasb-pmd-6.3.0/bin/run.sh: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/12qshljzfqb92vr12gm03p641ljmzasb-pmd-6.3.0...
/nix/store/12qshljzfqb92vr12gm03p641ljmzasb-pmd-6.3.0
```
