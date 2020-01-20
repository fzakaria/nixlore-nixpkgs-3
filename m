From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages/ssb-room: init at 1.1.2
Date: Mon, 20 Jan 2020 01:08:07 +0000
Message-ID: <78037.rc368340115@nixpkgs.nixlore.dev>
In-Reply-To: <78037.rc368311005@nixpkgs.nixlore.dev>
References: <78037@nixpkgs.nixlore.dev> <78037.rc368311005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78037#discussion_r368340115
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/composition-v13.nix b/pkgs/development/node-packages/composition-v13.nix
> @@ -2,7 +2,7 @@
> 
>  {pkgs ? import <nixpkgs> {
>      inherit system;
> -  }, system ? builtins.currentSystem, nodejs ? pkgs."nodejs-13_x"}:
> +  }, system ? builtins.currentSystem, nodejs ? pkgs."nodejs-8_x"}:

>@marsam did you created this file manually?

yes, I remember changing this line with `13_x`. Sorry about that!
