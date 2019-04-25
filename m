From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pydf: init at 12
Date: Thu, 25 Apr 2019 22:28:44 +0000
Message-ID: <60236.rc278755102@nixpkgs.nixlore.dev>
In-Reply-To: <60236.rc278754699@nixpkgs.nixlore.dev>
References: <60236@nixpkgs.nixlore.dev> <60236.rc278754699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60236#discussion_r278755102
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pydf/default.nix b/pkgs/applications/misc/pydf/default.nix
> @@ -0,0 +1,18 @@
> [...]
> +    sha256 = "7f47a7c3abfceb1ac04fc009ded538df1ae449c31203962a1471a4eb3bf21439";
> +  };
> +
> +  meta = with stdenv.lib; {
> +    description = "colourised df(1)-clone";
> +    homepage = http://kassiopeia.juls.savba.sk/~garabik/software/pydf/;
> +    license = licenses.publicDomain;
> +    maintainers = with maintainers; [ monsieurp ];

Yep! If you're good with git, it would be best to put it _before_ this commit, but if you don't know how, it isn't a big deal -- just add yourself in a second commit.
