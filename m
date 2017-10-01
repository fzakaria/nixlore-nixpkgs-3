From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] googler: init at 3.3
Date: Sun, 01 Oct 2017 21:40:06 +0000
Message-ID: <29997.rc142041400@nixpkgs.nixlore.dev>
In-Reply-To: <29997.patch.1c525fa687e6@nixpkgs.nixlore.dev>
References: <29997@nixpkgs.nixlore.dev> <29997.patch.1c525fa687e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29997#discussion_r142041400
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/googler/default.nix b/pkgs/applications/misc/googler/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  makeFlags = "PREFIX=$(out)";
> +
> +  meta = {
> +    homepage = https://github.com/jarun/googler;
> +    description = "Google Search, Google Site Search, Google News from the terminal";
> +    license = stdenv.licenses.gpl3;
> +    maintainers = with stdenv.maintainers; [ koral ];
> +  };

Add platforms.
