From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] gitlab: 10.8.0 -> 11.3.0, gitlab-ee: init at 11.3.0
Date: Tue, 25 Sep 2018 01:52:20 +0000
Message-ID: <45574.c424180998@nixpkgs.nixlore.dev>
In-Reply-To: <45574@nixpkgs.nixlore.dev>
References: <45574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45574#issuecomment-424180998
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45574&attempt_id=97a1afab-a2d9-4559-9ca5-27b89bee1ae5)

Attempted: gitlab, gitlab-workhorse, gitlab-shell, gitaly

Partial log (click to expand)
```
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/a2s28cjp4dwm0hnlvy9kqmyr6hwsac4s-gitaly-0.120.0-ruby/lib  /nix/store/a2s28cjp4dwm0hnlvy9kqmyr6hwsac4s-gitaly-0.120.0-ruby/bin
patching script interpreter paths in /nix/store/a2s28cjp4dwm0hnlvy9kqmyr6hwsac4s-gitaly-0.120.0-ruby
/nix/store/a2s28cjp4dwm0hnlvy9kqmyr6hwsac4s-gitaly-0.120.0-ruby/bin/ruby-cd: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/6nj00flqjl2qn7kbm1d97abv5q4jf0xj-wrapped-ruby-gitaly-env/bin/ruby"
/nix/store/a2s28cjp4dwm0hnlvy9kqmyr6hwsac4s-gitaly-0.120.0-ruby/bin/gitaly-ruby: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/6nj00flqjl2qn7kbm1d97abv5q4jf0xj-wrapped-ruby-gitaly-env/bin/ruby"
checking for references to /build in /nix/store/a2s28cjp4dwm0hnlvy9kqmyr6hwsac4s-gitaly-0.120.0-ruby...
/nix/store/89pbkf4ryrqcmpf5w020z1zashbgb3va-gitlab-11.3.0
/nix/store/yqlj3mcxh0wwjl2s5lf9fpnlrgiiqsrh-gitlab-workhorse-6.1.0
/nix/store/dm3kxwrby0nb57nc0a9qdm0ylzb06v6q-gitlab-shell-8.3.3
/nix/store/f7d0mqkyn5cldgzgqm8liqkr9wdqpvrc-gitaly-0.120.0-bin
```
