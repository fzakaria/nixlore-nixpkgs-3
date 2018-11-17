From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] planner: 20170425 -> unstable-2018-03-25
Date: Sat, 17 Nov 2018 18:43:52 +0000
Message-ID: <50517.rc234417454@nixpkgs.nixlore.dev>
In-Reply-To: <50517.patch.f9b6e1de30fd@nixpkgs.nixlore.dev>
References: <50517@nixpkgs.nixlore.dev> <50517.patch.f9b6e1de30fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50517#discussion_r234417454
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/planner/default.nix b/pkgs/applications/office/planner/default.nix
> @@ -10,24 +10,26 @@
>  , python
>  }:
>  
> -let version = "20170425";
> +let version = "20180325";

Shouldn't this be `unstable-2018-03-25`?
