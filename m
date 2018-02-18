From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clojure: 1.9.0.326 -> 1.9.0.273, refactor, closes #35136
Date: Sun, 18 Feb 2018 19:51:37 +0000
Message-ID: <35140.c366542281@nixpkgs.nixlore.dev>
In-Reply-To: <35140@nixpkgs.nixlore.dev>
References: <35140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35140#issuecomment-366542281
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35140&attempt_id=37ca7fd2-2976-4547-8c30-2f7eb59534c3)

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/na6f97rz7j5skk49hjhhhr4p58gpsxly-clojure-1.9.0.273
/nix/store/na6f97rz7j5skk49hjhhhr4p58gpsxly-clojure-1.9.0.273/bin/.clj-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/fcxliihmhm2ak9z4890gk0qw63zsbrcx-bash-4.4-p12/bin/bash"
/nix/store/na6f97rz7j5skk49hjhhhr4p58gpsxly-clojure-1.9.0.273/bin/.clojure-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/fcxliihmhm2ak9z4890gk0qw63zsbrcx-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/na6f97rz7j5skk49hjhhhr4p58gpsxly-clojure-1.9.0.273...
shrinking RPATHs of ELF executables and libraries in /nix/store/dyxh35f0xqaapy0skkpb717nbkj7ksy9-clojure-1.9.0.273-prefix
strip is /nix/store/adidfx4pa7vmvby0gjqqmiwg2x49yr27-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/dyxh35f0xqaapy0skkpb717nbkj7ksy9-clojure-1.9.0.273-prefix/libexec
patching script interpreter paths in /nix/store/dyxh35f0xqaapy0skkpb717nbkj7ksy9-clojure-1.9.0.273-prefix
checking for references to /build in /nix/store/dyxh35f0xqaapy0skkpb717nbkj7ksy9-clojure-1.9.0.273-prefix...
/nix/store/na6f97rz7j5skk49hjhhhr4p58gpsxly-clojure-1.9.0.273
```
