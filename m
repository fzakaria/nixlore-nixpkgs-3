From: "tg-x" <tg-x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ltc-tools: init at 0.6.4
Date: Mon, 12 Nov 2018 05:55:19 +0000
Message-ID: <47197.rc232541154@nixpkgs.nixlore.dev>
In-Reply-To: <47197.rc219690690@nixpkgs.nixlore.dev>
References: <47197@nixpkgs.nixlore.dev> <47197.rc219690690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47197#discussion_r232541154
X-GitHub-Login: tg-x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ltc-tools/default.nix b/pkgs/applications/audio/ltc-tools/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  makeFlags = [ "PREFIX=$(out)" ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://github.com/x42/ltc-tools";
> +    description = "Tools to deal with linear-timecode (LTC)";
> +    license = licenses.gpl2;
> +    platforms = platforms.unix;
> +    maintainers = with maintainers; [ ];

@nlewo @samueldr yes i was going to add myself, should be fixed now.
