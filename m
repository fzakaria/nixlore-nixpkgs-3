From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] gitlab: 10.8.0 -> 11.3.0, gitlab-ee: init at 11.3.0
Date: Tue, 25 Sep 2018 01:43:22 +0000
Message-ID: <45574.c424179669@nixpkgs.nixlore.dev>
In-Reply-To: <45574@nixpkgs.nixlore.dev>
References: <45574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45574#issuecomment-424179669
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45574&attempt_id=ee1de094-21ed-4f64-832b-a99755c548f0)

Attempted: gitaly

The following builds were skipped because they don't evaluate on aarch64-linux: gitlab,, gitlab-workhorse,, gitlab-shell,

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/kdpsml5g1grmz0fxx6gk6ccdk7khjy7a-gitaly-0.120.0-bin
checking for references to /build in /nix/store/kdpsml5g1grmz0fxx6gk6ccdk7khjy7a-gitaly-0.120.0-bin...
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
shrinking RPATHs of ELF executables and libraries in /nix/store/58rjvr2icnr3hhg66c9xsphimkmwg22d-gitaly-0.120.0-ruby
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/58rjvr2icnr3hhg66c9xsphimkmwg22d-gitaly-0.120.0-ruby/lib  /nix/store/58rjvr2icnr3hhg66c9xsphimkmwg22d-gitaly-0.120.0-ruby/bin
patching script interpreter paths in /nix/store/58rjvr2icnr3hhg66c9xsphimkmwg22d-gitaly-0.120.0-ruby
/nix/store/58rjvr2icnr3hhg66c9xsphimkmwg22d-gitaly-0.120.0-ruby/bin/ruby-cd: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/xpzhjhhiqnlqcw7fdyxrrw3jbv2madhg-wrapped-ruby-gitaly-env/bin/ruby"
/nix/store/58rjvr2icnr3hhg66c9xsphimkmwg22d-gitaly-0.120.0-ruby/bin/gitaly-ruby: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/xpzhjhhiqnlqcw7fdyxrrw3jbv2madhg-wrapped-ruby-gitaly-env/bin/ruby"
checking for references to /build in /nix/store/58rjvr2icnr3hhg66c9xsphimkmwg22d-gitaly-0.120.0-ruby...
```
