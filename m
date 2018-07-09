From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: guix: init at 0.15.0
Date: Mon, 09 Jul 2018 13:01:57 +0000
Message-ID: <43221.rc200992897@nixpkgs.nixlore.dev>
In-Reply-To: <43221.rc200955945@nixpkgs.nixlore.dev>
References: <43221@nixpkgs.nixlore.dev> <43221.rc200955945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43221#discussion_r200992897
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/guix/default.nix b/pkgs/tools/package-management/guix/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    autoreconfHook
> +    pkgconfig
> +  ];
> +
> +  buildInputs = [

thanks, added
