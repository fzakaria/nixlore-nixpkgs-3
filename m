From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uriparser: 0.8.6 -> 0.9.0
Date: Sat, 27 Oct 2018 20:25:48 +0000
Message-ID: <49306.c433652588@nixpkgs.nixlore.dev>
In-Reply-To: <49306@nixpkgs.nixlore.dev>
References: <49306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49306#issuecomment-433652588
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49306&attempt_id=04da75e4-9380-4381-9b04-49ecb7793ec7)

Attempted: uriparser

Partial log (click to expand)
```
checking for wprintf... yes
checking for reallocarray... yes
checking for pkg-config... /nix/store/sbg7j9ghnhl3kiw5gck9khhr2wwd5y8f-pkg-config-0.29.2/bin/pkg-config
checking pkg-config is at least version 0.9.0... yes
checking for GTEST... no
configure: error: Please install Googletest 1.8.1 or later.
                        Alternatively, you could pass --disable-test to the call to configure.
                        However, it is not recommended to disable the test suite.
builder for '/nix/store/r525fgipy2xryl2nb3yvfigqzyxw7vyz-uriparser-0.9.0.drv' failed with exit code 1
error: build of '/nix/store/r525fgipy2xryl2nb3yvfigqzyxw7vyz-uriparser-0.9.0.drv' failed
```
