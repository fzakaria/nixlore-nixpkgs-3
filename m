From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gitlab: 11.3.4 -> 11.4.0 (plus related)
Date: Tue, 23 Oct 2018 11:25:13 +0000
Message-ID: <48870.c432207638@nixpkgs.nixlore.dev>
In-Reply-To: <48870@nixpkgs.nixlore.dev>
References: <48870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48870#issuecomment-432207638
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48870&attempt_id=2d0f2d7a-f7d9-4102-bb13-44b2765825fa)

Attempted: gitaly, gitlab, gitlab-workhorse

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/flh0jkcn93g7phq8xgj3g8hxxyxkfkph-gitaly-0.125.1-ruby
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/flh0jkcn93g7phq8xgj3g8hxxyxkfkph-gitaly-0.125.1-ruby/lib  /nix/store/flh0jkcn93g7phq8xgj3g8hxxyxkfkph-gitaly-0.125.1-ruby/bin
patching script interpreter paths in /nix/store/flh0jkcn93g7phq8xgj3g8hxxyxkfkph-gitaly-0.125.1-ruby
/nix/store/flh0jkcn93g7phq8xgj3g8hxxyxkfkph-gitaly-0.125.1-ruby/bin/ruby-cd: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/d1grsnplz58y5mwis4pznl469fch58h6-wrapped-ruby-gitaly-env/bin/ruby"
/nix/store/flh0jkcn93g7phq8xgj3g8hxxyxkfkph-gitaly-0.125.1-ruby/bin/gitaly-ruby: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/d1grsnplz58y5mwis4pznl469fch58h6-wrapped-ruby-gitaly-env/bin/ruby"
checking for references to /build in /nix/store/flh0jkcn93g7phq8xgj3g8hxxyxkfkph-gitaly-0.125.1-ruby...
/nix/store/3bjn8g4jsp5kkvnjp1kd58x1vlbxf763-gitaly-0.125.1-bin
/nix/store/qbvjbiirw06rz2vrxdg4yqi8jdxwc7hi-gitlab-11.4.0
/nix/store/197k1w3llfyxv7y4w2a2p4bl840yn53r-gitlab-workhorse-7.0.0
```
