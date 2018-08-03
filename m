From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bundler: 1.16.2 -> 1.16.3
Date: Fri, 03 Aug 2018 18:52:45 +0000
Message-ID: <44404.c410344675@nixpkgs.nixlore.dev>
In-Reply-To: <44404@nixpkgs.nixlore.dev>
References: <44404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44404#issuecomment-410344675
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44404&attempt_id=7e1958a2-8149-4b8d-b720-19688bbeed27)

Attempted: weechat, travis, sass, gitaly, bundix, vulnix, fastlane

Partial log (click to expand)
```
/nix/store/jq176h4ina3lp5kh6sbq0vac0xnc726w-gitaly-0.100.0-ruby/vendor/gitlab_git/lib/gitlab/git/support/format-git-cat-file-input: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/f32srrdsi3fd31m1rp0d7gx5sa7b6x70-wrapped-ruby-gitaly-env/bin/ruby"
checking for references to /tmp/nix-build-gitaly-0.100.0.drv-0 in /nix/store/jq176h4ina3lp5kh6sbq0vac0xnc726w-gitaly-0.100.0-ruby...
building path(s) ‘/nix/store/5nr8gbf90ncg8vqkmkh4gbfa8awyrrzl-weechat’
/nix/store/5nr8gbf90ncg8vqkmkh4gbfa8awyrrzl-weechat
/nix/store/qcslx4zivsnjdy8axylp27j6n8ky3r8w-travis-1.8.8
/nix/store/35mfrwna1mqid7r23i7xqynn4njv68sw-sass-3.5.6
/nix/store/21nk0ib93wywxn6pgh0lmqg717jaa629-gitaly-0.100.0-bin
/nix/store/9gim22h0r4w3hhm7b54l3zv0iyydf1ps-bundix-2.3.1
/nix/store/bhh1sy7cqw94smpbgwga2m84ad60cmpd-vulnix-1.7.1
/nix/store/azkbn9njj0wnc8z3zsaa6iybnim1dmhw-fastlane-2.91.0
```
