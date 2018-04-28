From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromium: skia patch appears to be still needed with 66 on aarch64
Date: Sat, 28 Apr 2018 00:51:06 +0000
Message-ID: <39633.c385126898@nixpkgs.nixlore.dev>
In-Reply-To: <39633@nixpkgs.nixlore.dev>
References: <39633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39633#issuecomment-385126898
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39633&attempt_id=8cb59e27-fac5-4cba-bba4-59dbfb88b069)

Attempted: chromium

Partial log (click to expand)
```
[9724/32000] CXX obj/third_party/protobuf/protoc_lib/java_file.o
[9725/32000] CXX obj/skia/skia/GrProxyProvider.o
[9726/32000] CXX obj/skia/skia/GrContext.o
[9727/32000] CXX obj/skia/skia/GrPathProcessor.o
[9728/32000] CXX obj/skia/skia/GrReducedClip.o
[9729/32000] CXX obj/skia/skia/GrRenderTargetContext.o
ninja: build stopped: subcommand failed.
builder for '/nix/store/jdjqb1yasbigvh8xw5i0nzn5anw8g6qw-chromium-66.0.3359.117.drv' failed with exit code 1
cannot build derivation '/nix/store/4sdw3s7ff8ssyhwwf5yzj8j59jzplnf7-chromium-66.0.3359.117.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/4sdw3s7ff8ssyhwwf5yzj8j59jzplnf7-chromium-66.0.3359.117.drv' failed
```
