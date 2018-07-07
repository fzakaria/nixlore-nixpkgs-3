From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gsignond: init at 1.0.7
Date: Sat, 07 Jul 2018 10:36:23 +0000
Message-ID: <43133.rc200808943@nixpkgs.nixlore.dev>
In-Reply-To: <43133.patch.1917c7de875b@nixpkgs.nixlore.dev>
References: <43133@nixpkgs.nixlore.dev> <43133.patch.1917c7de875b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43133#discussion_r200808943
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gsignond/default.nix b/pkgs/development/libraries/gsignond/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  meta = with stdenv.lib; {
> +    description = "a D-Bus service which performs user authentication on behalf of it's clients";
> +    homepage = https://gitlab.com/accounts-sso/gsignond;
> +    license = licenses.lgpl2;
> +    maintainers = with maintainers; [ worldofpeace ];
> +    platforms = platforms.linux;
> +  };
> +}

Missing trailing newline.
