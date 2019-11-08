From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] epr: init at 2.3.0b
Date: Fri, 08 Nov 2019 15:34:43 +0000
Message-ID: <73038.rc344231830@nixpkgs.nixlore.dev>
In-Reply-To: <73038.patch.c3bece90929e@nixpkgs.nixlore.dev>
References: <73038@nixpkgs.nixlore.dev> <73038.patch.c3bece90929e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73038#discussion_r344231830
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/epr/default.nix b/pkgs/applications/misc/epr/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +    sha256 = "1a6md3015284hzmx0sby5kl59p7lwv73sq7sid35vrr15zrl0aw7";
> +  };
> +
> +  meta = with lib; {
> +    description = "CLI Epub Reader";
> +    homepage = "https://github.com/wustho/epr";
> +    license = licenses.mit;
> +    maintainers = [ ];

hi, can you add yourself as a maintainer?
