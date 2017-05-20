From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mikutter: new package
Date: Sat, 20 May 2017 14:25:37 +0000
Message-ID: <25852.rc117610510@nixpkgs.nixlore.dev>
In-Reply-To: <25852.patch.34b0bacc4ddb@nixpkgs.nixlore.dev>
References: <25852@nixpkgs.nixlore.dev> <25852.patch.34b0bacc4ddb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25852#discussion_r117610510
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/mikutter/default.nix b/pkgs/applications/networking/instant-messengers/mikutter/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    substituteAll ${./mikutter.desktop} $out/share/applications/mikutter.desktop
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "An extensible Twitter client";
> +    homepage = "https://mikutter.hachune.net";
> +    platforms = ruby.meta.platforms;
> +    license = licenses.mit;

Do you want to maintain this package?
