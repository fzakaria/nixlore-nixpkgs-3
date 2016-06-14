From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Feature/beam package improvements
Date: Tue, 14 Jun 2016 15:13:10 +0000
Message-ID: <16122.c225914091@nixpkgs.nixlore.dev>
In-Reply-To: <16122@nixpkgs.nixlore.dev>
References: <16122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16122#issuecomment-225914091
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
===> Upgrading erlware_commons ({pkg,<<"erlware_commons">>,<<"0.20.0">>})
===> A request is being made that violates Nix hermicity This request has been stopped. Details of the request are as follows:
===> Requesnt: get https://s3.amazonaws.com:443/s3.hex.pm/tarballs/erlware_commons-0.20.0.tar?
Makefile:39: recipe for target 'install' failed
make: *** [install] Error 1
builder for ‘/nix/store/3v0lbav9pg6q0m2wskp321jiwirfazar-hex2nix-0.0.5.drv’ failed with exit code 2
```
