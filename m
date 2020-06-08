From: "mir06" <mir06@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] liberfa: init at 1.7.0
Date: Mon, 08 Jun 2020 07:53:32 +0000
Message-ID: <79842.rc436515020@nixpkgs.nixlore.dev>
In-Reply-To: <79842.rc400994893@nixpkgs.nixlore.dev>
References: <79842@nixpkgs.nixlore.dev> <79842.rc400994893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79842#discussion_r436515020
X-GitHub-Login: mir06
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/liberfa/default.nix b/pkgs/development/libraries/liberfa/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  };
> +
> +  configureFlags = [ "--enable-shared" ];
> +
> +  meta = with stdenv.lib; {
> +    description = "A C library containing key algorithms for astronomy, and is based on the SOFA library published by the International Astronomical Union (IAU).";
> +    homepage = "https://github.com/liberfa/erfa";
> +    license = "https://github.com/liberfa/erfa/blob/master/LICENSE";

Thanks for the advice. I'll put it into next commit.
