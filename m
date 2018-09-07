From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weechat: fix quoting for ${} syntax
Date: Fri, 07 Sep 2018 16:56:03 +0000
Message-ID: <46324.c419501775@nixpkgs.nixlore.dev>
In-Reply-To: <46324@nixpkgs.nixlore.dev>
References: <46324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46324#issuecomment-419501775
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46324&attempt_id=e30b586f-b04a-42bb-90b1-738cb706bd00)

Attempted: weechat

Partial log (click to expand)
```
these derivations will be built:
  /nix/store/6wkzhkbg40637xp1xpx73dx02fkj1j07-weechat.drv
  /nix/store/rcyfnqsaj9drf8l4bs5f08ww06hfxn78-weechat-headless.drv
  /nix/store/166a59padphsrlm0d3nxajwn6479j0y0-weechat-bin-env.drv
building '/nix/store/rcyfnqsaj9drf8l4bs5f08ww06hfxn78-weechat-headless.drv'...
building '/nix/store/6wkzhkbg40637xp1xpx73dx02fkj1j07-weechat.drv'...
building '/nix/store/166a59padphsrlm0d3nxajwn6479j0y0-weechat-bin-env.drv'...
created 2 symlinks in user environment
/nix/store/5n5kbsabvbijddpc76h1n8r9s4sqsh5r-weechat-bin-env
```
