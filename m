From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fetchFromGitHub: add goPackagePath similar to meta.homepage
Date: Thu, 01 Nov 2018 19:20:10 +0000
Message-ID: <49595.c435155216@nixpkgs.nixlore.dev>
In-Reply-To: <49595@nixpkgs.nixlore.dev>
References: <49595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49595#issuecomment-435155216
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49595&attempt_id=ca926654-ae62-4b14-a134-33c2cd783e00)

Attempted: circleci-cli, gh-ost, saml2aws, wuzz

Partial log (click to expand)
```
github.com/github/gh-ost/vendor/github.com/siddontang/go-mysql/mysql
github.com/github/gh-ost/vendor/gopkg.in/gcfg.v1
github.com/github/gh-ost/vendor/github.com/outbrain/golib/sqlutils
github.com/github/gh-ost/vendor/github.com/siddontang/go-mysql/packet
github.com/github/gh-ost/vendor/github.com/siddontang/go-mysql/client
github.com/github/gh-ost/go/sql
github.com/github/gh-ost/go/mysql
github.com/github/gh-ost/go/base
builder for '/nix/store/y7yjj5sk57m28i29iyy49lcbj6h5qjhl-gh-ost-1.0.36.drv' failed with exit code 3
error: build of '/nix/store/y7yjj5sk57m28i29iyy49lcbj6h5qjhl-gh-ost-1.0.36.drv' failed
```
