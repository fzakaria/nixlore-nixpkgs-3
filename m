From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxd: added patch for fixing path `/usr/share/misc/usb.ids`
Date: Sun, 03 May 2020 23:09:18 +0000
Message-ID: <86660.rc419172814@nixpkgs.nixlore.dev>
In-Reply-To: <86660.rc419168566@nixpkgs.nixlore.dev>
References: <86660@nixpkgs.nixlore.dev> <86660.rc419168566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86660#discussion_r419172814
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/lxd/default.nix b/pkgs/tools/admin/lxd/default.nix
> @@ -19,6 +19,11 @@ buildGoPackage rec {
>      sha256 = "0sxkyjayn7yyiy9kvbdlpkl58lwsl2rhlxnncg628f2kad2zgkdx";
>    };
>  
> +  patchPhase = ''

Could you give some additional information why this is the better option?
