From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] liberfa: init at 1.7.0
Date: Tue, 09 Jun 2020 08:49:20 +0000
Message-ID: <79842.rc437241690@nixpkgs.nixlore.dev>
In-Reply-To: <79842.rc436610795@nixpkgs.nixlore.dev>
References: <79842@nixpkgs.nixlore.dev> <79842.rc436610795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79842#discussion_r437241690
X-GitHub-Login: timokau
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
> +    description = "Essential Routines for Fundamental Astronomy";
> +    homepage = "https://github.com/liberfa/erfa";
> +    license = "licenses.erfa";

Great :) Ping me once you've made the changes, I don't trust github to notify me on new commits (sometimes it does, sometimes it doesn't).
