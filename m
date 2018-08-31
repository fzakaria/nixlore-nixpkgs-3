From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curaengine: patch for compatibility with cmake 3.12
Date: Fri, 31 Aug 2018 14:10:00 +0000
Message-ID: <45869.c417676213@nixpkgs.nixlore.dev>
In-Reply-To: <45869@nixpkgs.nixlore.dev>
References: <45869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45869#issuecomment-417676213
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45869&attempt_id=68523660-276a-494a-90ec-1fc03926187f)

Attempted: curaengine

Partial log (click to expand)
```
-- Installing: /nix/store/7jv5d1c4zc3vj4ck6hr4grgbimqgzm9x-curaengine-3.4.1/bin/CuraEngine
-- Set runtime path of "/nix/store/7jv5d1c4zc3vj4ck6hr4grgbimqgzm9x-curaengine-3.4.1/bin/CuraEngine" to "/nix/store/7jv5d1c4zc3vj4ck6hr4grgbimqgzm9x-curaengine-3.4.1/lib"
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7jv5d1c4zc3vj4ck6hr4grgbimqgzm9x-curaengine-3.4.1
shrinking /nix/store/7jv5d1c4zc3vj4ck6hr4grgbimqgzm9x-curaengine-3.4.1/bin/CuraEngine
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7jv5d1c4zc3vj4ck6hr4grgbimqgzm9x-curaengine-3.4.1/bin
patching script interpreter paths in /nix/store/7jv5d1c4zc3vj4ck6hr4grgbimqgzm9x-curaengine-3.4.1
checking for references to /build in /nix/store/7jv5d1c4zc3vj4ck6hr4grgbimqgzm9x-curaengine-3.4.1...
/nix/store/7jv5d1c4zc3vj4ck6hr4grgbimqgzm9x-curaengine-3.4.1
```
