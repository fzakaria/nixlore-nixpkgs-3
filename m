From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gitlab: 11.3.4 -> 11.4.0 (plus related)
Date: Tue, 23 Oct 2018 10:46:00 +0000
Message-ID: <48870.c432196616@nixpkgs.nixlore.dev>
In-Reply-To: <48870@nixpkgs.nixlore.dev>
References: <48870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48870#issuecomment-432196616
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48870&attempt_id=65e45155-8416-44dc-bbd8-911afcd10d7c)

Attempted: gitaly, gitlab-runner, gitlab-workhorse

The following builds were skipped because they don't evaluate on x86_64-darwin: gitlab

Partial log (click to expand)
```
Successfully installed github-linguist-6.2.0
1 gem installed
post-installation fixup
patching script interpreter paths in /nix/store/8yzqa3c87yry0207l0wzyfn04bgp6k5i-ruby2.5.3-github-linguist-6.2.0
/nix/store/8yzqa3c87yry0207l0wzyfn04bgp6k5i-ruby2.5.3-github-linguist-6.2.0/lib/ruby/gems/2.5.0/gems/github-linguist-6.2.0/bin/git-linguist: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/7gjr06z9x5m0qil5ghk9py5vdcvr08nc-ruby-2.5.3/bin/ruby"
/nix/store/8yzqa3c87yry0207l0wzyfn04bgp6k5i-ruby2.5.3-github-linguist-6.2.0/lib/ruby/gems/2.5.0/gems/github-linguist-6.2.0/bin/linguist: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/7gjr06z9x5m0qil5ghk9py5vdcvr08nc-ruby-2.5.3/bin/ruby"
cannot build derivation '/nix/store/wyzpbprmiqpc4nzy99sml5zjqjyhvjn8-gitaly-env.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/0dd2a8jfy870hxzwvm7357dgfgdh917k-wrapped-ruby-gitaly-env.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/g2y32nay3ljb1sx79q7dn1d3h912k0yl-gitaly-0.125.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/g2y32nay3ljb1sx79q7dn1d3h912k0yl-gitaly-0.125.1.drv' failed
```
