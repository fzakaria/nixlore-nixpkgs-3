From: "johnramsden" <johnramsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onboard: 1.4.1
Date: Mon, 17 Jul 2017 12:31:58 +0000
Message-ID: <24986.rc127694854@nixpkgs.nixlore.dev>
In-Reply-To: <24986.rc127648035@nixpkgs.nixlore.dev>
References: <24986@nixpkgs.nixlore.dev> <24986.rc127648035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24986#discussion_r127694854
X-GitHub-Login: johnramsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/onboard/default.nix b/pkgs/applications/misc/onboard/default.nix
> @@ -0,0 +1,134 @@
> +{ config
> +, pkgs

Right, I think this was leftover from when I was using it in my personal config and I forgot to change it. Same with disabling tests, i'll remove both.
