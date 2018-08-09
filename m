From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waf: 2.0.6 -> 2.0.10
Date: Thu, 09 Aug 2018 18:55:32 +0000
Message-ID: <44832.c411860913@nixpkgs.nixlore.dev>
In-Reply-To: <44832@nixpkgs.nixlore.dev>
References: <44832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44832#issuecomment-411860913
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44832&attempt_id=54915c7b-d44a-434e-98f6-fa9e92a8ad4c)

Attempted: waf

Partial log (click to expand)
```
Waf: Leaving directory `/build/source/build'
'build' finished successfully (10.652s)
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/v12p4pa0w1rwm6indkf0qp46c84mwjng-waf-2.0.10
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/v12p4pa0w1rwm6indkf0qp46c84mwjng-waf-2.0.10
/nix/store/v12p4pa0w1rwm6indkf0qp46c84mwjng-waf-2.0.10: interpreter directive changed from "/usr/bin/env python" to "/nix/store/hpsfqcw18x66bq6175m1iq2wp7w90vi4-python3-3.6.6/bin/python"
checking for references to /build in /nix/store/v12p4pa0w1rwm6indkf0qp46c84mwjng-waf-2.0.10...
/nix/store/v12p4pa0w1rwm6indkf0qp46c84mwjng-waf-2.0.10
```
