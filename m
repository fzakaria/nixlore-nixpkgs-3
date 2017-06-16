From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] piwik & piwik service: init at 3.0.4
Date: Fri, 16 Jun 2017 18:59:40 +0000
Message-ID: <26073.rc122511487@nixpkgs.nixlore.dev>
In-Reply-To: <26073.rc122310164@nixpkgs.nixlore.dev>
References: <26073@nixpkgs.nixlore.dev> <26073.rc122310164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26073#discussion_r122511487
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/piwik/default.nix b/pkgs/servers/web-apps/piwik/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +      --add-flags "$out/share/console"
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "A real-time web analytics application";
> +    license = licenses.gpl3Plus;
> +    homepage = https://piwik.org/;
> +    platforms = platforms.all;

I thought you had to be part of the NixOS github organization to be a maintainer. 😅
