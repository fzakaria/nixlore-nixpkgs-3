From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] 3proxy: init at 0.8.13
Date: Tue, 27 Aug 2019 08:09:28 +0000
Message-ID: <67507.rc317946854@nixpkgs.nixlore.dev>
In-Reply-To: <67507.rc317941670@nixpkgs.nixlore.dev>
References: <67507@nixpkgs.nixlore.dev> <67507.rc317941670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67507#discussion_r317946854
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/3proxy/default.nix b/pkgs/applications/networking/3proxy/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +      --replace '$(DESTDIR)$(prefix)' '$(DESTDIR)'
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Tiny free proxy server";
> +    homepage = https://github.com/z3APA3A/3proxy;
> +    license = licenses.gpl2;
> +

Did anyway.
