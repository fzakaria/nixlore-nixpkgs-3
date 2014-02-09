From: "PkmX" <PkmX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Upgrade bumblebee
Date: Sun, 09 Feb 2014 18:26:08 +0000
Message-ID: <1661.c34581476@nixpkgs.nixlore.dev>
In-Reply-To: <1661@nixpkgs.nixlore.dev>
References: <1661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1661#issuecomment-34581476
X-GitHub-Login: PkmX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor It appears that we are using the wheel group instead (see [here](https://github.com/NixOS/nixpkgs/blob/fe38031168620d0bc30c0b79f464f3c04c99f9d1/pkgs/tools/X11/bumblebee/default.nix#L71)), so it worked fine for me since I'm in wheel on my system.

I think we should use the bumblebee group as upstream wants to and keep wheel group exclusively for `su`/`sudo` access.
