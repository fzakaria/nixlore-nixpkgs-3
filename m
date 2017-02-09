From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caddy: 0.9.2 -> 0.9.5 (backport)
Date: Thu, 09 Feb 2017 00:21:51 +0000
Message-ID: <22544.c278506962@nixpkgs.nixlore.dev>
In-Reply-To: <22544@nixpkgs.nixlore.dev>
References: <22544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22544#issuecomment-278506962
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Travis: "The repository at NixOS/nixpkgs was not found."

@rnhmjoj thanks!

I tried to build it on OS X 10.10.5, NixOS 16.03 and elementary OS 0.4 (based on Ubuntu 16.04) but it failed.

I used `nix-shell -p nox --run "nox-review pr 22544"`

https://gist.github.com/davidak/3d9769674519ea69993236650658cd7c
https://gist.github.com/davidak/d5f47d2c2f61ee7ca1a7af71dcbaa6e1
https://gist.github.com/davidak/4692867cc90a9ee842ec84b669360013
