From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uriparser: 0.8.6 -> 0.9.0
Date: Sat, 27 Oct 2018 20:27:02 +0000
Message-ID: <49306.c433652667@nixpkgs.nixlore.dev>
In-Reply-To: <49306@nixpkgs.nixlore.dev>
References: <49306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49306#issuecomment-433652667
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49306&attempt_id=e27de2b2-b742-46b4-990b-623e521ffdce)

Attempted: uriparser

Partial log (click to expand)
```
checking for wprintf... yes
checking for reallocarray... yes
checking for pkg-config... /nix/store/g8pbp9a8gk76wbx8wglkvpjzhj113mmg-pkg-config-0.29.2/bin/pkg-config
checking pkg-config is at least version 0.9.0... yes
checking for GTEST... no
configure: error: Please install Googletest 1.8.1 or later.
                        Alternatively, you could pass --disable-test to the call to configure.
                        However, it is not recommended to disable the test suite.
builder for '/nix/store/bla57pvd0scpigryd2ik0ilpsdpja2x8-uriparser-0.9.0.drv' failed with exit code 1
error: build of '/nix/store/bla57pvd0scpigryd2ik0ilpsdpja2x8-uriparser-0.9.0.drv' failed
```
