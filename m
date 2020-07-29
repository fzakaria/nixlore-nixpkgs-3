From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/iwd: add `networks` and `interfaces` option
Date: Wed, 29 Jul 2020 15:04:13 +0000
Message-ID: <75800.c665719523@nixpkgs.nixlore.dev>
In-Reply-To: <75800@nixpkgs.nixlore.dev>
References: <75800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75800#issuecomment-665719523
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@onny fixed the issue for you.

Also modified the `preStart` script to remove symlinks to `/nix/store` that aren't part of `cfg.networks` anymore.
