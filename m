From: "PanAeon" <PanAeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add skypeforlinux beta (new)
Date: Mon, 24 Apr 2017 17:02:56 +0000
Message-ID: <25155.rc113001419@nixpkgs.nixlore.dev>
In-Reply-To: <25155.rc112840358@nixpkgs.nixlore.dev>
References: <25155@nixpkgs.nixlore.dev> <25155.rc112840358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25155#discussion_r113001419
X-GitHub-Login: PanAeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/skypeforlinux/default.nix b/pkgs/applications/networking/instant-messengers/skypeforlinux/default.nix
> @@ -0,0 +1,100 @@
> [...]
> +      --replace /usr/share/ $out/share/
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Linux client for skype";
> +    homepage = "https://www.skype.com";
> +    license = licenses.unfree;
> +    platforms = [ "x86_64-linux" ];

Sure, I'll add myself as a maintainer. I'll try to update pull request later today.
