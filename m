From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openisns: 0.97 -> 0.98
Date: Wed, 21 Mar 2018 06:15:45 +0000
Message-ID: <37535.c374842350@nixpkgs.nixlore.dev>
In-Reply-To: <37535@nixpkgs.nixlore.dev>
References: <37535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37535#issuecomment-374842350
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37535&attempt_id=a5f9d9c3-e5a0-432a-8b9b-bb00306e6970)

Attempted: openisns

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/88jx6wnyqsqiqff67z5q5gqjp9ic9lgx-open-isns-0.98
checking for references to /build in /nix/store/88jx6wnyqsqiqff67z5q5gqjp9ic9lgx-open-isns-0.98...
moving /nix/store/88jx6wnyqsqiqff67z5q5gqjp9ic9lgx-open-isns-0.98/sbin/* to /nix/store/88jx6wnyqsqiqff67z5q5gqjp9ic9lgx-open-isns-0.98/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/s2y5k1c75wlbkqv87rjy62f79sd8lczc-open-isns-0.98-lib
shrinking /nix/store/s2y5k1c75wlbkqv87rjy62f79sd8lczc-open-isns-0.98-lib/lib/libisns.so.0
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/s2y5k1c75wlbkqv87rjy62f79sd8lczc-open-isns-0.98-lib/lib
patching script interpreter paths in /nix/store/s2y5k1c75wlbkqv87rjy62f79sd8lczc-open-isns-0.98-lib
checking for references to /build in /nix/store/s2y5k1c75wlbkqv87rjy62f79sd8lczc-open-isns-0.98-lib...
/nix/store/88jx6wnyqsqiqff67z5q5gqjp9ic9lgx-open-isns-0.98
```
