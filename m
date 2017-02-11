From: "esoeylemez" <esoeylemez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zdbsp: init at 1.19
Date: Sat, 11 Feb 2017 04:49:30 +0000
Message-ID: <22604.rc100660284@nixpkgs.nixlore.dev>
In-Reply-To: <22604.rc100451184@nixpkgs.nixlore.dev>
References: <22604@nixpkgs.nixlore.dev> <22604.rc100451184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22604#discussion_r100660284
X-GitHub-Login: esoeylemez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/zdoom/zdbsp.nix b/pkgs/games/zdoom/zdbsp.nix
> @@ -0,0 +1,27 @@
> [...]
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "ZDoom's internal node builder for DOOM maps";
> +    homepage = "https://zdoom.org/wiki/ZDBSP";
> +    license = licenses.gpl2Plus;
> +    maintainers = with maintainers; [ertes];
> +    platforms = platforms.linux;

Only that I haven't tested it on other platforms (and because zdoom is marked as Linux-only, too).
