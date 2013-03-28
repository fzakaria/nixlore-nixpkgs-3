From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mesa: use buildEnv to join mesa(noglu) and glu
Date: Thu, 28 Mar 2013 09:36:40 +0000
Message-ID: <405.c15576237@nixpkgs.nixlore.dev>
In-Reply-To: <405@nixpkgs.nixlore.dev>
References: <405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405#issuecomment-15576237
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For getting such builds from Hydra I use `sudo nix-pull http://hydra.nixos.org/job/nixpkgs/xorg-test/evince/channel/latest/MANIFEST` or other jobs that depend on packages I need. I still don't understand why hydra's binary cache doesn't contain all that Hydra builds.

My experience that directly using Hydra dynamic binary cache is actually
enough, but in this specific case I was not sure I want to merge without
testing myself.
