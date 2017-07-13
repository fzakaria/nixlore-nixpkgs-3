From: "afrepues" <afrepues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gitlab: 8.17.6 -> 9.4.5
Date: Thu, 13 Jul 2017 14:44:17 +0000
Message-ID: <27159.rc127237232@nixpkgs.nixlore.dev>
In-Reply-To: <27159.rc127073635@nixpkgs.nixlore.dev>
References: <27159@nixpkgs.nixlore.dev> <27159.rc127073635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27159#discussion_r127237232
X-GitHub-Login: afrepues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
> @@ -475,6 +526,7 @@ in {
>          gitAndTools.git
>          openssh
>          nodejs
> +        procps

That is addressed in the `postPatch` phase in the Gitlab package, maybe there is where an update is needed?
