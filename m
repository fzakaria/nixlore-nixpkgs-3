From: "pstn" <pstn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kodi-cli: Init at 1.1.1
Date: Thu, 22 Nov 2018 22:57:19 +0000
Message-ID: <50892.rc235827116@nixpkgs.nixlore.dev>
In-Reply-To: <50892.rc235580195@nixpkgs.nixlore.dev>
References: <50892@nixpkgs.nixlore.dev> <50892.rc235580195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50892#discussion_r235827116
X-GitHub-Login: pstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi-cli/default.nix b/pkgs/applications/video/kodi-cli/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    inherit (src.meta) homepage;
> +    description = "Kodi/XBMC bash script to send Kodi commands using JSON RPC. It also allows sending YouTube videos to Kodi";
> +    license = licenses.gpl2;
> +    platforms = platforms.all;
> +    maintainers = [ maintainers.pstn ];

I'm already in there somewhere. Wouldn't @GrahamcOfBorg complain otherwise btw?
