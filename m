From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ltc-tools: init at 0.6.4
Date: Sun, 23 Sep 2018 07:30:28 +0000
Message-ID: <47197.rc219690690@nixpkgs.nixlore.dev>
In-Reply-To: <47197.patch.46a46db8c17b@nixpkgs.nixlore.dev>
References: <47197@nixpkgs.nixlore.dev> <47197.patch.46a46db8c17b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47197#discussion_r219690690
X-GitHub-Login: nlewo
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

Do you want to be the maintainer?
