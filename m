From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weechat: add NixOS module
Date: Sun, 07 Jan 2018 00:58:15 +0000
Message-ID: <33523.rc160038411@nixpkgs.nixlore.dev>
In-Reply-To: <33523.rc160031252@nixpkgs.nixlore.dev>
References: <33523@nixpkgs.nixlore.dev> <33523.rc160031252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33523#discussion_r160038411
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/weechat.nix b/nixos/modules/services/misc/weechat.nix
> @@ -0,0 +1,69 @@
> [...]
> +      description = "Weechat state directory.";
> +      type = types.str;
> +      default = "/var/lib/weechat";
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    users = {

Good point. Probably a sensible thing to do then 👍
