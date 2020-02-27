From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.dash-renderer: 1.2.3 -> 1.2.4
Date: Thu, 27 Feb 2020 06:09:07 +0000
Message-ID: <81152.r365433489@nixpkgs.nixlore.dev>
In-Reply-To: <81152@nixpkgs.nixlore.dev>
References: <81152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81152#pullrequestreview-365433489
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

regression in dash packages

```
  ERROR: No matching distribution found for dash-renderer==1.2.3 (from dash==1.8.0)
cannot build derivation '/nix/store/wp76n24b2dggdpmlip81ashw7s016n5g-env.drv': 3 dependencies couldn't be built
[4 built (3 failed), 10 copied (70.9 MiB), 10.1 MiB DL]
error: build of '/nix/store/wp76n24b2dggdpmlip81ashw7s016n5g-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/81152
3 package failed to build:
python27Packages.dash python37Packages.dash python38Packages.dash

3 package built:
python27Packages.dash-renderer python37Packages.dash-renderer python38Packages.dash-renderer
```
