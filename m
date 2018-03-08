From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitless: 0.8.5 -> 0.8.6
Date: Thu, 08 Mar 2018 18:06:05 +0000
Message-ID: <36545.c371572225@nixpkgs.nixlore.dev>
In-Reply-To: <36545@nixpkgs.nixlore.dev>
References: <36545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36545#issuecomment-371572225
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36545&attempt_id=b7d0c708-c204-46a0-bd28-31853ef62bca)

Partial log (click to expand)
```
Successfully installed gitless-0.8.6
/build/source
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hf42hgl7c3an4qan5caw5x9bqim057ps-gitless-0.8.6
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/hf42hgl7c3an4qan5caw5x9bqim057ps-gitless-0.8.6/lib  /nix/store/hf42hgl7c3an4qan5caw5x9bqim057ps-gitless-0.8.6/bin
patching script interpreter paths in /nix/store/hf42hgl7c3an4qan5caw5x9bqim057ps-gitless-0.8.6
checking for references to /build in /nix/store/hf42hgl7c3an4qan5caw5x9bqim057ps-gitless-0.8.6...
wrapping `/nix/store/hf42hgl7c3an4qan5caw5x9bqim057ps-gitless-0.8.6/bin/gl'...
/nix/store/hf42hgl7c3an4qan5caw5x9bqim057ps-gitless-0.8.6
```
