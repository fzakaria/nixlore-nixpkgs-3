From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] httplab: 0.1.0 -> 0.3.0
Date: Tue, 27 Feb 2018 03:37:15 +0000
Message-ID: <35730.c368736662@nixpkgs.nixlore.dev>
In-Reply-To: <35730@nixpkgs.nixlore.dev>
References: <35730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35730#issuecomment-368736662
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35730&attempt_id=7bbb27f6-e0ad-492b-b305-2b119c7dd92a)

Partial log (click to expand)
```
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/xcj03lcwy88k0kv4mymsimgjmzjxwgdn-httplab-0.3.0-bin/bin 
patching script interpreter paths in /nix/store/xcj03lcwy88k0kv4mymsimgjmzjxwgdn-httplab-0.3.0-bin
checking for references to /tmp/nix-build-httplab-0.3.0.drv-0 in /nix/store/xcj03lcwy88k0kv4mymsimgjmzjxwgdn-httplab-0.3.0-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/7xbnwqxgi2vznr4jsc22zj71ard39q1a-httplab-0.3.0
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/7xbnwqxgi2vznr4jsc22zj71ard39q1a-httplab-0.3.0
/nix/store/7xbnwqxgi2vznr4jsc22zj71ard39q1a-httplab-0.3.0/share/go/src/github.com/gchaincl/httplab/contrib/stunnel/makecert.sh: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-httplab-0.3.0.drv-0 in /nix/store/7xbnwqxgi2vznr4jsc22zj71ard39q1a-httplab-0.3.0...
/nix/store/xcj03lcwy88k0kv4mymsimgjmzjxwgdn-httplab-0.3.0-bin
```
