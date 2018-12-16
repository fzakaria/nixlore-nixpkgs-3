From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fltrator : init at 2.3
Date: Sun, 16 Dec 2018 18:29:01 +0000
Message-ID: <52021.rc241990966@nixpkgs.nixlore.dev>
In-Reply-To: <52021.rc241722207@nixpkgs.nixlore.dev>
References: <52021@nixpkgs.nixlore.dev> <52021.rc241722207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52021#discussion_r241990966
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/fltrator/default.nix b/pkgs/games/fltrator/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    sha256 = "125aqq1sfrm0c9cm6gyylwdmc8xrb0rjf563xvw7q28sdbl6ayp7";
> +  };
> +
> +
> +  buildInputs = [ fltk unzip which libjpeg ];
> +
> +  unpackPhase = ''
> +  unzip $src

That was because I deleted unzip from the nativeBuildInput.
