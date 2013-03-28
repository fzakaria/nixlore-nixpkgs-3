From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mesa: use buildEnv to join mesa(noglu) and glu
Date: Thu, 28 Mar 2013 09:02:27 +0000
Message-ID: <405.c15574521@nixpkgs.nixlore.dev>
In-Reply-To: <405@nixpkgs.nixlore.dev>
References: <405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405#issuecomment-15574521
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For getting such builds from Hydra I use `sudo nix-pull http://hydra.nixos.org/job/nixpkgs/xorg-test/evince/channel/latest/MANIFEST` or other jobs that depend on packages I need. I still don't understand why hydra's binary cache doesn't contain all that Hydra builds.

EDIT: sorry, I didn't realize it hasn't been merged yet, so I'll do it now to simplify testing :-)
