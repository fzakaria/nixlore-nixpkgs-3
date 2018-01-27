From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pmidi: init at 1.7.1
Date: Sat, 27 Jan 2018 22:18:53 +0000
Message-ID: <34344.rc164283057@nixpkgs.nixlore.dev>
In-Reply-To: <34344.patch.5ba11ca00e0d@nixpkgs.nixlore.dev>
References: <34344@nixpkgs.nixlore.dev> <34344.patch.5ba11ca00e0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34344#discussion_r164283057
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/pmidi/default.nix b/pkgs/applications/audio/pmidi/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +    sha256 = sourceSha256;
> +  };
> +
> +  buildInputs = [ alsaLib ];
> +
> +  meta = with stdenv.lib; {
> +    description = "";
> +    maintainers = with maintainers; [ lheckemann ];

Homepage: http://www.parabola.me.uk/alsa/pmidi.html
Description?
Please set `license = licenses.unfree` and mentiod that no license was specified.
