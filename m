From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ltc-tools: init at 0.6.4
Date: Mon, 12 Nov 2018 00:05:48 +0000
Message-ID: <47197.rc232511750@nixpkgs.nixlore.dev>
In-Reply-To: <47197.rc219690690@nixpkgs.nixlore.dev>
References: <47197@nixpkgs.nixlore.dev> <47197.rc219690690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47197#discussion_r232511750
X-GitHub-Login: samueldr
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

@tg-x ^ Ideally you would also maintain the packages you contribute.

Otherwise everything seems in order here.

(I guess from previous packages contributions you won't add yourself. I guess in a couple more days without a response it can be merged.)
