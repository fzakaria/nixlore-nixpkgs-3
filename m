From: "vi" <vi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Provide correct instructions how to upgrade Nix without nixpkgs.
Date: Fri, 04 Nov 2016 20:00:47 +0000
Message-ID: <17631.c258533061@nixpkgs.nixlore.dev>
In-Reply-To: <17631@nixpkgs.nixlore.dev>
References: <17631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17631#issuecomment-258533061
X-GitHub-Login: vi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Feedback requested on IRC:

Situation:
-  ‘nix-env --version’ -> `nix-env (Nix) 1.10`
- `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion` -> `"17.03pre94828.ecbb932"`
- `uname -om` -> `x86_64 GNU/Linux`
- Link on the [wiki](https://nixos.org/wiki/How_to_update_when_Nix_is_too_old_to_evaluate_Nixpkgs) is 404 not found

Working solution provided [on IRC](https://botbot.me/freenode/nixos/msg/75990927/):

`nix-env -i /nix/store/mln2lswvkyx6x7j6pcx80cyf06fsc12m-nix-1.11.2`
