From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cutecom: 0.45.0 -> 0.50.0
Date: Fri, 31 Aug 2018 02:48:33 +0000
Message-ID: <45838.c417534331@nixpkgs.nixlore.dev>
In-Reply-To: <45838@nixpkgs.nixlore.dev>
References: <45838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45838#issuecomment-417534331
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45838&attempt_id=d6dacde6-7da9-4bf1-bffd-cadb0269e5c1)

Attempted: cutecom

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jrnrj3jzmwymrx9y08f1dlwb75p20v8i-cutecom-0.50.0
shrinking /nix/store/jrnrj3jzmwymrx9y08f1dlwb75p20v8i-cutecom-0.50.0/bin/cutecom
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jrnrj3jzmwymrx9y08f1dlwb75p20v8i-cutecom-0.50.0/bin
patching script interpreter paths in /nix/store/jrnrj3jzmwymrx9y08f1dlwb75p20v8i-cutecom-0.50.0
checking for references to /build in /nix/store/jrnrj3jzmwymrx9y08f1dlwb75p20v8i-cutecom-0.50.0...
postPatchMkspecs
postPatchMkspecs
/nix/store/jrnrj3jzmwymrx9y08f1dlwb75p20v8i-cutecom-0.50.0
```
