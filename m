From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitcoin: 0.15.1 -> 0.16.0
Date: Thu, 01 Mar 2018 14:56:20 +0000
Message-ID: <36121.c369617392@nixpkgs.nixlore.dev>
In-Reply-To: <36121@nixpkgs.nixlore.dev>
References: <36121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36121#issuecomment-369617392
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36121&attempt_id=8e4ae2e9-40ec-44fb-854b-c8147306c734)

Partial log (click to expand)
```
Try '/nix/store/h4i092yq3v0dh48g3flj5nvyh27sdw6a-bison-3.0.4/bin/bison --help' for more information.

** BUILD FAILED **

The following build commands failed:

(1 failure)
builder for '/nix/store/zgm4av2j3ypbavpqwnq630macpc63jf1-shell_cmds-osx-10.11.6.drv' failed with exit code 1
cannot build derivation '/nix/store/s5d9cl3bgj2l688f9blnvdqh6xh16zan-bitcoind-0.16.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/s5d9cl3bgj2l688f9blnvdqh6xh16zan-bitcoind-0.16.0.drv' failed
```
