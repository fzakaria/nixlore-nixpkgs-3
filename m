From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sway: 1.0 -> 1.1.1
Date: Tue, 04 Jun 2019 13:53:23 +0000
Message-ID: <62608.rc290307309@nixpkgs.nixlore.dev>
In-Reply-To: <62608.rc290303798@nixpkgs.nixlore.dev>
References: <62608@nixpkgs.nixlore.dev> <62608.rc290303798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62608#discussion_r290307309
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wlroots/default.nix b/pkgs/development/libraries/wlroots/default.nix
> @@ -6,15 +6,15 @@
>  
>  let
>    pname = "wlroots";
> -  version = "0.5.0";
> +  version = "0.6.0";

(It's probably legacy though, because automatic pname-version is pretty new)
