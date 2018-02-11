From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.aioconsole: init at 0.1.7
Date: Sun, 11 Feb 2018 17:43:28 +0000
Message-ID: <34853.c364771094@nixpkgs.nixlore.dev>
In-Reply-To: <34853@nixpkgs.nixlore.dev>
References: <34853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34853#issuecomment-364771094
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34853&attempt_id=5c271f1e-40b1-4ea6-9d14-02e943e103aa)

Partial log (click to expand)
```
/build/aioconsole-0.1.7
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/x52gi694a5i0l3p7qlhiw40ib74lf5hb-python3.6-aioconsole-0.1.7
strip is /nix/store/xmpjypwjmp2qi1chs5kr0hacnh161ls4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/x52gi694a5i0l3p7qlhiw40ib74lf5hb-python3.6-aioconsole-0.1.7/lib  /nix/store/x52gi694a5i0l3p7qlhiw40ib74lf5hb-python3.6-aioconsole-0.1.7/bin
patching script interpreter paths in /nix/store/x52gi694a5i0l3p7qlhiw40ib74lf5hb-python3.6-aioconsole-0.1.7
checking for references to /build in /nix/store/x52gi694a5i0l3p7qlhiw40ib74lf5hb-python3.6-aioconsole-0.1.7...
wrapping `/nix/store/x52gi694a5i0l3p7qlhiw40ib74lf5hb-python3.6-aioconsole-0.1.7/bin/apython'...
/nix/store/39plpq9qb1c29q077skm7pjh4m508iy7-python2.7-aioconsole-0.1.7
/nix/store/x52gi694a5i0l3p7qlhiw40ib74lf5hb-python3.6-aioconsole-0.1.7
```
