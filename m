From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] gitlab: 11.4.4 -> 11.5.0
Date: Fri, 23 Nov 2018 19:20:37 +0000
Message-ID: <50962.c441306506@nixpkgs.nixlore.dev>
In-Reply-To: <50962@nixpkgs.nixlore.dev>
References: <50962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50962#issuecomment-441306506
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50962&attempt_id=d83d5dda-e400-4cf2-bf1a-b30fb31715c0)

Attempted: gitaly, gitlab-shell, gitlab-workhorse

The following builds were skipped because they don't evaluate on x86_64-darwin: gitlab

Partial log (click to expand)
```
Successfully installed github-linguist-6.2.0
1 gem installed
post-installation fixup
patching script interpreter paths in /nix/store/rj6q2vra97zca98qiick5yrggqm0kf9s-ruby2.5.3-github-linguist-6.2.0
/nix/store/rj6q2vra97zca98qiick5yrggqm0kf9s-ruby2.5.3-github-linguist-6.2.0/lib/ruby/gems/2.5.0/gems/github-linguist-6.2.0/bin/git-linguist: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/q27qm9xz6hza35i76z0jmvxijhp9gb8m-ruby-2.5.3/bin/ruby"
/nix/store/rj6q2vra97zca98qiick5yrggqm0kf9s-ruby2.5.3-github-linguist-6.2.0/lib/ruby/gems/2.5.0/gems/github-linguist-6.2.0/bin/linguist: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/q27qm9xz6hza35i76z0jmvxijhp9gb8m-ruby-2.5.3/bin/ruby"
cannot build derivation '/nix/store/277dxkwwbsr10shw478sjzfv0m4c91by-gitaly-env.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/2p6i1nailjss6lg5g8ys4frmwgvj94x7-wrapped-ruby-gitaly-env.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/2wjv2259q42pqv1m0p0nhgwjyv2ysgnh-gitaly-0.129.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/2wjv2259q42pqv1m0p0nhgwjyv2ysgnh-gitaly-0.129.0.drv' failed
```
