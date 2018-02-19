From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clojure: 1.9.0.273 -> 1.9.0.329
Date: Mon, 19 Feb 2018 01:11:16 +0000
Message-ID: <35160.c366566273@nixpkgs.nixlore.dev>
In-Reply-To: <35160@nixpkgs.nixlore.dev>
References: <35160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35160#issuecomment-366566273
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35160&attempt_id=aa838c95-5413-4ed1-9cf6-a71774b178b6)

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/6xq1b74kd0hgx7c6rrp1valsph592im4-clojure-1.9.0.329
/nix/store/6xq1b74kd0hgx7c6rrp1valsph592im4-clojure-1.9.0.329/bin/.clj-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/fcxliihmhm2ak9z4890gk0qw63zsbrcx-bash-4.4-p12/bin/bash"
/nix/store/6xq1b74kd0hgx7c6rrp1valsph592im4-clojure-1.9.0.329/bin/.clojure-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/fcxliihmhm2ak9z4890gk0qw63zsbrcx-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/6xq1b74kd0hgx7c6rrp1valsph592im4-clojure-1.9.0.329...
shrinking RPATHs of ELF executables and libraries in /nix/store/j7npzbfwxny6bbk9rpx84wki3jc88f3n-clojure-1.9.0.329-prefix
strip is /nix/store/adidfx4pa7vmvby0gjqqmiwg2x49yr27-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/j7npzbfwxny6bbk9rpx84wki3jc88f3n-clojure-1.9.0.329-prefix/libexec
patching script interpreter paths in /nix/store/j7npzbfwxny6bbk9rpx84wki3jc88f3n-clojure-1.9.0.329-prefix
checking for references to /build in /nix/store/j7npzbfwxny6bbk9rpx84wki3jc88f3n-clojure-1.9.0.329-prefix...
/nix/store/6xq1b74kd0hgx7c6rrp1valsph592im4-clojure-1.9.0.329
```
