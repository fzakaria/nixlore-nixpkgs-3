From: "jD91mZM2" <jD91mZM2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xidlehook: 0.7.1 -> 0.8.0
Date: Sat, 23 Nov 2019 16:36:47 +0000
Message-ID: <73962.r321918256@nixpkgs.nixlore.dev>
In-Reply-To: <73962@nixpkgs.nixlore.dev>
References: <73962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73962#pullrequestreview-321918256
X-GitHub-Login: jD91mZM2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

If this means rust 1.39 is now in nixpkgs, cool! As there's nowadays a crate2nix file bundled along with xidlehook, I think we could spare some of that hydra server's poor resources and potentially maintainer efforts by copying the default.nix available there. See how I did for powerline-rs in https://github.com/NixOS/nixpkgs/pull/71976 :)
