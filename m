From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: 0.104.3 -> 0.106.5
Date: Wed, 04 Mar 2020 11:28:48 +0000
Message-ID: <81711.rc387607029@nixpkgs.nixlore.dev>
In-Reply-To: <81711.rc387604400@nixpkgs.nixlore.dev>
References: <81711@nixpkgs.nixlore.dev> <81711.rc387604400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81711#discussion_r387607029
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
> @@ -2,7 +2,7 @@
>  # Do not edit!
>  
>  {
> -  version = "0.104.3";
> +  version = "0.106.0b2";

I am trying to bump to latest now which is a bit newer, but `parse-requirements.py` is failing.

But I'm missing these commits too. I had cherry-picked some but I guess I need to actually rebase on master...
