From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost: explicitly disable of python
Date: Mon, 27 Aug 2018 21:54:32 +0000
Message-ID: <45679.c416381597@nixpkgs.nixlore.dev>
In-Reply-To: <45679@nixpkgs.nixlore.dev>
References: <45679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45679#issuecomment-416381597
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45679&attempt_id=fc898d1b-0bf2-4963-be51-2673faac9367)

Attempted: boost162

Partial log (click to expand)
```
/nix/store/2kdbpwcl9h90n179qj2s5lrrrz7i0zcx-boost-1.62.0/lib/libboost_math_tr1.dylib: fixing dylib
/nix/store/2kdbpwcl9h90n179qj2s5lrrrz7i0zcx-boost-1.62.0/lib/libboost_atomic.dylib: fixing dylib
/nix/store/2kdbpwcl9h90n179qj2s5lrrrz7i0zcx-boost-1.62.0/lib/libboost_date_time.dylib: fixing dylib
/nix/store/2kdbpwcl9h90n179qj2s5lrrrz7i0zcx-boost-1.62.0/lib/libboost_system.dylib: fixing dylib
/nix/store/2kdbpwcl9h90n179qj2s5lrrrz7i0zcx-boost-1.62.0/lib/libboost_math_c99.dylib: fixing dylib
/nix/store/2kdbpwcl9h90n179qj2s5lrrrz7i0zcx-boost-1.62.0/lib/libboost_chrono.dylib: fixing dylib
/nix/store/2kdbpwcl9h90n179qj2s5lrrrz7i0zcx-boost-1.62.0/lib/libboost_context.dylib: fixing dylib
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/5s8ypfi8whcpzxslvih5pignqi1dhmi1-boost-1.62.0-dev
/nix/store/2kdbpwcl9h90n179qj2s5lrrrz7i0zcx-boost-1.62.0
```
