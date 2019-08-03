From: "oscarcarlsson" <oscarcarlsson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] countdown: init at 1.0.0
Date: Sat, 03 Aug 2019 21:28:32 +0000
Message-ID: <65411.rc310363412@nixpkgs.nixlore.dev>
In-Reply-To: <65411.rc307692980@nixpkgs.nixlore.dev>
References: <65411@nixpkgs.nixlore.dev> <65411.rc307692980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65411#discussion_r310363412
X-GitHub-Login: oscarcarlsson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/countdown/default.nix b/pkgs/applications/misc/countdown/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  };
> +
> +  goDeps = ./deps.nix;
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/antonmedv/countdown;
> +    description = "Terminal countdown timer";
> +    maintainers = with maintainers; [ ];

I've added myself as a maintainer for the package!
