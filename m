From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazel: Set a sensible strict action environment.
Date: Wed, 18 Jul 2018 15:09:26 +0000
Message-ID: <43530.c405965645@nixpkgs.nixlore.dev>
In-Reply-To: <43530@nixpkgs.nixlore.dev>
References: <43530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43530#issuecomment-405965645
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43530&attempt_id=0e14a306-5690-4ee1-a042-dd7285b8c9d1)

Attempted: bazel

Partial log (click to expand)
```
copying path '/nix/store/1vmpmfr713fpp8pwvpfqvibhy2hz0dmw-openjdk-8u172b11' from 'https://cache.nixos.org'...
building '/nix/store/f78ywnwf78ihvncn6hd4s9iyl76crs8n-bazel-0.15.1.drv'...
unpacking sources
unpacking source archive /nix/store/62081xrk8ipgcj9a0xm8dvcpk657sjfg-bazel-0.15.1-dist.zip
source root is .
setting SOURCE_DATE_EPOCH to timestamp 315532800 of file ./tools/zip/BUILD.tools
patching sources
substitute(): ERROR: file 'src/main/java/com/google/devtools/build/lib/bazel/rules/BazelConfiguration.java' does not exist
builder for '/nix/store/f78ywnwf78ihvncn6hd4s9iyl76crs8n-bazel-0.15.1.drv' failed with exit code 1
error: build of '/nix/store/f78ywnwf78ihvncn6hd4s9iyl76crs8n-bazel-0.15.1.drv' failed
```
