From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Remove networking.hostConf option
Date: Fri, 29 Nov 2019 11:10:16 +0000
Message-ID: <74032.rc352086480@nixpkgs.nixlore.dev>
In-Reply-To: <74032.rc349921832@nixpkgs.nixlore.dev>
References: <74032@nixpkgs.nixlore.dev> <74032.rc349921832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74032#discussion_r352086480
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/networking.nix b/nixos/modules/config/networking.nix
> @@ -41,19 +41,6 @@ in
>        '';
>      };
>  
> -    networking.hostConf = lib.mkOption {
> -      type = types.lines;
> -      default = "multi on";

@flokli I've studied the man pages but got still no clue about how this should be expressed in nsswitch.conf. Could you provide an example?
