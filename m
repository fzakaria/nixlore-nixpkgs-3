From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mediathekview: 9 -> 13.2.1
Date: Fri, 18 Jan 2019 09:58:19 +0000
Message-ID: <38964.rc248984781@nixpkgs.nixlore.dev>
In-Reply-To: <38964.patch.88098b14d4d5@nixpkgs.nixlore.dev>
References: <38964@nixpkgs.nixlore.dev> <38964.patch.88098b14d4d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38964#discussion_r248984781
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mediathekview/default.nix b/pkgs/applications/video/mediathekview/default.nix
> @@ -1,31 +1,31 @@
> [...]
> -    license = stdenv.lib.licenses.gpl3;
> -    maintainers = [ maintainers.chaoflow ];
> -    platforms = platforms.linux;  #  also macOS and cygwin, but not investigated, yet
> +    description = "Offers access to the Mediathek of different tv stations (ARD, ZDF, Arte, etc.)";
> +    homepage = https://mediathekview.de/;
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ chaoflow moredread ];
> +    platforms = platforms.all;

Did you test this?
