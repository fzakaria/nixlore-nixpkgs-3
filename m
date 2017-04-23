From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add skypeforlinux beta (new)
Date: Sun, 23 Apr 2017 17:48:53 +0000
Message-ID: <25155.rc112840358@nixpkgs.nixlore.dev>
In-Reply-To: <25155.patch.18de0c3ae56a@nixpkgs.nixlore.dev>
References: <25155@nixpkgs.nixlore.dev> <25155.patch.18de0c3ae56a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25155#discussion_r112840358
X-GitHub-Login: Mic92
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

Do you want to maintain this package?
