From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.geary: add patch for longer client test timeout
Date: Fri, 08 Nov 2019 20:41:46 +0000
Message-ID: <72998.c551982434@nixpkgs.nixlore.dev>
In-Reply-To: <72998@nixpkgs.nixlore.dev>
References: <72998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72998#issuecomment-551982434
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In a recent eval the gnome tests and pantheon test failed because the client tests timed out
* https://nix-cache.s3.amazonaws.com/log/sb307yx1ik9rz9909f89qp0vmdmhynq0-geary-3.34.1.drv

https://hydra.nixos.org/build/106049892
https://hydra.nixos.org/build/106051014
