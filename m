From: "pmahoney" <pmahoney@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acme-client: init at 0.1.6
Date: Thu, 18 Jan 2018 14:43:38 +0000
Message-ID: <33996.rc162360580@nixpkgs.nixlore.dev>
In-Reply-To: <33996.rc162264390@nixpkgs.nixlore.dev>
References: <33996@nixpkgs.nixlore.dev> <33996.rc162264390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33996#discussion_r162360580
X-GitHub-Login: pmahoney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/acme-client/default.nix b/pkgs/tools/networking/acme-client/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  preConfigure = ''
> +    export PREFIX="$out"
> +  '';
> +
> +  meta = {
> +    homepage = https://kristaps.bsd.lv/acme-client/;
> +    description = "Secure acme/Let's Encrypt client";
> +    platforms = stdenv.lib.platforms.all;

Great review, appreciate the careful look! Will make all those changes.
