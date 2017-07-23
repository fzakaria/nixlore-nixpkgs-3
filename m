From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setroot: 1.4.4 -> 2.0.1
Date: Sun, 23 Jul 2017 09:16:33 +0000
Message-ID: <27564.rc128914260@nixpkgs.nixlore.dev>
In-Reply-To: <27564.patch.0304177ced11@nixpkgs.nixlore.dev>
References: <27564@nixpkgs.nixlore.dev> <27564.patch.0304177ced11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27564#discussion_r128914260
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/setroot/default.nix b/pkgs/tools/X11/setroot/default.nix
> @@ -5,14 +5,14 @@
>  assert enableXinerama -> libXinerama != null;
>  
>  stdenv.mkDerivation rec {
> -  version = "1.4.4";
> +  version = "2017-01-24";

Is there a reason not to upgrade to `2.0` instead?
