From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] gitlab: 10.8.0 -> 11.3.0, gitlab-ee: init at 11.3.0
Date: Tue, 25 Sep 2018 01:39:38 +0000
Message-ID: <45574.c424179018@nixpkgs.nixlore.dev>
In-Reply-To: <45574@nixpkgs.nixlore.dev>
References: <45574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45574#issuecomment-424179018
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45574&attempt_id=bf312f97-926d-44b1-b11c-5a24d7c97c57)

Attempted: gitaly

The following builds were skipped because they don't evaluate on x86_64-linux: gitlab,, gitlab-workhorse,, gitlab-shell,

Partial log (click to expand)
```
checking for references to /build in /nix/store/f7d0mqkyn5cldgzgqm8liqkr9wdqpvrc-gitaly-0.120.0-bin...
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
shrinking RPATHs of ELF executables and libraries in /nix/store/a2s28cjp4dwm0hnlvy9kqmyr6hwsac4s-gitaly-0.120.0-ruby
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/a2s28cjp4dwm0hnlvy9kqmyr6hwsac4s-gitaly-0.120.0-ruby/lib  /nix/store/a2s28cjp4dwm0hnlvy9kqmyr6hwsac4s-gitaly-0.120.0-ruby/bin
patching script interpreter paths in /nix/store/a2s28cjp4dwm0hnlvy9kqmyr6hwsac4s-gitaly-0.120.0-ruby
/nix/store/a2s28cjp4dwm0hnlvy9kqmyr6hwsac4s-gitaly-0.120.0-ruby/bin/gitaly-ruby: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/6nj00flqjl2qn7kbm1d97abv5q4jf0xj-wrapped-ruby-gitaly-env/bin/ruby"
/nix/store/a2s28cjp4dwm0hnlvy9kqmyr6hwsac4s-gitaly-0.120.0-ruby/bin/ruby-cd: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/6nj00flqjl2qn7kbm1d97abv5q4jf0xj-wrapped-ruby-gitaly-env/bin/ruby"
/nix/store/f7d0mqkyn5cldgzgqm8liqkr9wdqpvrc-gitaly-0.120.0-bin
checking for references to /build in /nix/store/a2s28cjp4dwm0hnlvy9kqmyr6hwsac4s-gitaly-0.120.0-ruby...
```
