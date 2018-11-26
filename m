From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] [18.09] Gitlab 11.5.0
Date: Mon, 26 Nov 2018 21:15:26 +0000
Message-ID: <51072.c441800524@nixpkgs.nixlore.dev>
In-Reply-To: <51072@nixpkgs.nixlore.dev>
References: <51072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51072#issuecomment-441800524
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51072&attempt_id=5270b3aa-5030-48b7-a331-edf9e9c01976)

Attempted: gitaly, gitlab-shell, gitlab-workhorse

The following builds were skipped because they don't evaluate on x86_64-darwin: gitlab

Partial log (click to expand)
```
Successfully installed github-linguist-6.2.0
1 gem installed
post-installation fixup
patching script interpreter paths in /nix/store/0fphzj2y8qmbpkr7m365w1b91z0bxm1r-ruby2.5.3-github-linguist-6.2.0
/nix/store/0fphzj2y8qmbpkr7m365w1b91z0bxm1r-ruby2.5.3-github-linguist-6.2.0/lib/ruby/gems/2.5.0/gems/github-linguist-6.2.0/bin/git-linguist: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/dlsp4m6g9cz69pbx1a9q27x9fnmyhgxk-ruby-2.5.3/bin/ruby"
/nix/store/0fphzj2y8qmbpkr7m365w1b91z0bxm1r-ruby2.5.3-github-linguist-6.2.0/lib/ruby/gems/2.5.0/gems/github-linguist-6.2.0/bin/linguist: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/dlsp4m6g9cz69pbx1a9q27x9fnmyhgxk-ruby-2.5.3/bin/ruby"
cannot build derivation '/nix/store/g7cib802r73pyxf3nfarphdab022h68n-gitaly-env.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/c1s2vaa7k764vp5nz54x1fa5g4w1c41a-wrapped-ruby-gitaly-env.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/3z289kx7jqg5gikby344skvvq7jvfp1m-gitaly-0.129.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/3z289kx7jqg5gikby344skvvq7jvfp1m-gitaly-0.129.0.drv' failed
```
