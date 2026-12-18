From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/rayfish: init
Date: Fri, 18 Dec 2026 20:54:07 +0000
Message-ID: <601808.rc4983168367@nixpkgs.nixlore.dev>
In-Reply-To: <601808.patch.0eb8351ae018@nixpkgs.nixlore.dev>
References: <601808@nixpkgs.nixlore.dev> <601808.patch.0eb8351ae018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601808#discussion_r4983168367
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218205407.o64YkYA9QkOEBQ6p-XWYOSzcJJtfBD3QNHYkjRsAadI@z>

> diff --git a/nixos/tests/rayfish.nix b/nixos/tests/rayfish.nix
> @@ -0,0 +1,27 @@
> +{ lib, ... }:
> +{
> +  name = "rayfish";
> +  meta.maintainers = with lib.maintainers; [ malix ];

see: https://github.com/NixOS/nixpkgs/pull/601808/changes#r4983146872
