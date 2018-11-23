From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] gitlab: 11.4.4 -> 11.5.0
Date: Fri, 23 Nov 2018 19:34:45 +0000
Message-ID: <50962.c441308158@nixpkgs.nixlore.dev>
In-Reply-To: <50962@nixpkgs.nixlore.dev>
References: <50962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50962#issuecomment-441308158
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50962&attempt_id=82633bd1-c408-4137-bef5-4cc73fdad5e5)

Attempted: gitaly, gitlab, gitlab-shell, gitlab-workhorse

Partial log (click to expand)
```
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gyrvgpisjh3h36bhhpq0wgm6s92vybzn-gitaly-0.129.0-ruby/lib  /nix/store/gyrvgpisjh3h36bhhpq0wgm6s92vybzn-gitaly-0.129.0-ruby/bin
patching script interpreter paths in /nix/store/gyrvgpisjh3h36bhhpq0wgm6s92vybzn-gitaly-0.129.0-ruby
/nix/store/gyrvgpisjh3h36bhhpq0wgm6s92vybzn-gitaly-0.129.0-ruby/bin/gitaly-ruby: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/wrhy5njcaz0p0drpw0zpc4jdj0s6bg5j-wrapped-ruby-gitaly-env/bin/ruby"
/nix/store/gyrvgpisjh3h36bhhpq0wgm6s92vybzn-gitaly-0.129.0-ruby/bin/ruby-cd: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/wrhy5njcaz0p0drpw0zpc4jdj0s6bg5j-wrapped-ruby-gitaly-env/bin/ruby"
checking for references to /build in /nix/store/gyrvgpisjh3h36bhhpq0wgm6s92vybzn-gitaly-0.129.0-ruby...
/nix/store/81ih53nlqf5k1k9bvpqd4lbnap0zqvf0-gitaly-0.129.0-bin
/nix/store/ybgzqmm6k2f861lli9855avs5qsdx81d-gitlab-11.5.0
/nix/store/xj9kmq8cgz68pkg1y7xzmzqs77qqv3zs-gitlab-shell-8.4.1
/nix/store/axwjsamwb0lc2zy71mvhvx81y7jgh04h-gitlab-workhorse-7.1.0
```
