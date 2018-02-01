From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: compute extraComponents from config
Date: Thu, 01 Feb 2018 16:02:55 +0000
Message-ID: <34494.rc165401742@nixpkgs.nixlore.dev>
In-Reply-To: <34494.rc165396492@nixpkgs.nixlore.dev>
References: <34494@nixpkgs.nixlore.dev> <34494.rc165396492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34494#discussion_r165401742
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/home-assistant.nix b/nixos/tests/home-assistant.nix
> @@ -17,13 +17,16 @@ in {
>              homeassistant = {
>                name = "Home";
>                time_zone = "UTC";
> +              latitude = "0.0";
> +              longitude = "0.0";

I had to put something because this is a required part of the config. If you happen to know Atlantis' coordinates, I'd be happy to take them instead :)
