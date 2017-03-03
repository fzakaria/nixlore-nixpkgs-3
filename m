From: "despairblue" <despairblue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cache.nixos.org sometimes unreachable
Date: Fri, 03 Mar 2017 12:23:36 +0000
Message-ID: <14874.c283940426@nixpkgs.nixlore.dev>
In-Reply-To: <14874@nixpkgs.nixlore.dev>
References: <14874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14874#issuecomment-283940426
X-GitHub-Login: despairblue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar I was on the newest nixos-unstable branch from nixpkgs-channels (when I'm home I can check for the specific commit), but I think it's [that one](https://github.com/NixOS/nixpkgs-channels/commit/45344fdf193ad8aebcc7e3d4c1c997c8067b7b16), since it was the most current this morning (5 hours ago).

I did `nix-env -i all -f ~/git/nixpkgs/` *all* is a meta package in my `~/nixpkgs/config.nix`. I'll try just installing ed when I'm home.
