From: "mrVanDalo" <mrVanDalo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navi: init 2.1.1
Date: Sat, 14 Mar 2020 18:56:34 +0000
Message-ID: <82476.rc392610889@nixpkgs.nixlore.dev>
In-Reply-To: <82476.rc392607748@nixpkgs.nixlore.dev>
References: <82476@nixpkgs.nixlore.dev> <82476.rc392607748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82476#discussion_r392610889
X-GitHub-Login: mrVanDalo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/navi/default.nix b/pkgs/applications/misc/navi/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  '';
> +  buildInputs = [ makeWrapper ];
> +
> +  meta = with stdenv.lib; {
> +    description = "An interactive cheatsheet tool for the command-line";
> +    homepage = "https://github.com/denisidoro/navi";
> +    license = licenses.asl20;
> +    platforms = platforms.linux;

I guess it works also on other systems, but I can't verify that.
