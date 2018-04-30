From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spidermonkey_52: 52.6.0 -> 52.7.4
Date: Mon, 30 Apr 2018 18:42:51 +0000
Message-ID: <39736.c385491025@nixpkgs.nixlore.dev>
In-Reply-To: <39736@nixpkgs.nixlore.dev>
References: <39736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39736#issuecomment-385491025
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39736&attempt_id=8c0d7b93-7cdf-4d90-9a17-75f31b03f974)

Attempted: spidermonkey_52

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/47rbdzbgccrrdc63fnsnwklria9clmms-spidermonkey-52.7.4
shrinking /nix/store/47rbdzbgccrrdc63fnsnwklria9clmms-spidermonkey-52.7.4/lib/libmozjs-52.so
shrinking /nix/store/47rbdzbgccrrdc63fnsnwklria9clmms-spidermonkey-52.7.4/bin/js52
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/47rbdzbgccrrdc63fnsnwklria9clmms-spidermonkey-52.7.4/lib  /nix/store/47rbdzbgccrrdc63fnsnwklria9clmms-spidermonkey-52.7.4/bin
patching script interpreter paths in /nix/store/47rbdzbgccrrdc63fnsnwklria9clmms-spidermonkey-52.7.4
/nix/store/47rbdzbgccrrdc63fnsnwklria9clmms-spidermonkey-52.7.4/bin/js52-config: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/47rbdzbgccrrdc63fnsnwklria9clmms-spidermonkey-52.7.4...
/nix/store/47rbdzbgccrrdc63fnsnwklria9clmms-spidermonkey-52.7.4
```
