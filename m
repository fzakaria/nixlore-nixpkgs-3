From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Find a solution to distribute `mongodb` despite its license restrictions
Date: Wed, 09 Sep 2020 09:31:44 +0000
Message-ID: <83433.c689446606@nixpkgs.nixlore.dev>
In-Reply-To: <83433@nixpkgs.nixlore.dev>
References: <83433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83433#issuecomment-689446606
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ThibaultLemaire we discussed the issue in a videocall about the 20.03 release and it has been made clear that we don't want to build/distribute packages with an "unfree" license[1].

> Can we somehow easily setup our own cache?

A tutorial (not tried it out though) on how to setup a small binary cache can be found here: https://fmnxl.com/blog/setting-up-nix-binary-cache/

Alternatively, you can also self-host your own [Hydra](https://github.com/nixos/hydra) or use [Cachix](https://cachix.org/).

[1] https://youtu.be/7h-1jeLPHQU?t=1068
