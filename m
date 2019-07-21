From: "gazally" <gazally@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package `arcan` and `durden`
Date: Sun, 21 Jul 2019 02:42:34 +0000
Message-ID: <49626.c513514419@nixpkgs.nixlore.dev>
In-Reply-To: <49626@nixpkgs.nixlore.dev>
References: <49626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49626#issuecomment-513514419
X-GitHub-Login: gazally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was curious about the various Arcan tools (clipboard, image viewer, network proxy, wayland bridge) so I packaged them.  There had been a lot of change in the tools directory between the last release and master, so I packaged the tools from master.  So the latest commit in [my branch](https://github.com/gazally/nixpkgs/tree/arcan) adds `arcan-unstable`, `xarcan-unstable` and several child packages under `arcanTools-unstable`.

I haven't figured out how to get the Wayland bridge to work, but I wasn't using Wayland before this so may be missing something obvious.

I have been running `arcan-unstable` and `xarcan-unstable` with Durden on my laptop for about a week now and am finding it very usable and stable.
