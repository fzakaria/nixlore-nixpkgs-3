From: "tsaeger" <tsaeger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.dotfiles: 0.6.3 -> 0.6.4
Date: Fri, 08 Sep 2017 20:02:45 +0000
Message-ID: <29066.rc137878161@nixpkgs.nixlore.dev>
In-Reply-To: <29066.rc137867592@nixpkgs.nixlore.dev>
References: <29066@nixpkgs.nixlore.dev> <29066.rc137867592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29066#discussion_r137878161
X-GitHub-Login: tsaeger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/dotfiles/default.nix b/pkgs/applications/misc/dotfiles/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +  meta = with stdenv.lib; {
> +    description = "Easily manage your dotfiles";
> +    homepage = https://github.com/jbernard/dotfiles;
> +    license = licenses.isc;
> +  };
> +
> +  src = fetchurl {

done.
