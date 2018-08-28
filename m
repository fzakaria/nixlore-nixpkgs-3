From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodePackages: 6_x -> 8_x
Date: Tue, 28 Aug 2018 11:41:32 +0000
Message-ID: <45700.c416553339@nixpkgs.nixlore.dev>
In-Reply-To: <45700@nixpkgs.nixlore.dev>
References: <45700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45700#issuecomment-416553339
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my system CrashPlanSmb and twitter-bootstrap fails to build:

```
Unable to load plugin O2 please make sure that it is installed under or at the same level as less
builder for '/nix/store/db0sig0sja0hp6pyh0sxcv7fb804jq6y-twitter-bootstrap-2.3.2.drv' failed with exit code 1
error: build of '/nix/store/6a76vf26jmrig0hpq5zbmk0h1ndmvks5-CrashPlanSmb_6.7.0_1512021600670_4503.drv', '/nix/store/db0sig0sja0hp6pyh0sxcv7fb804jq6y-twitter-bootstrap-2.3.2.drv' failed
```
