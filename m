From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] maxx: init at 1.1.0
Date: Tue, 04 Jul 2017 10:22:21 +0000
Message-ID: <27096.rc125440444@nixpkgs.nixlore.dev>
In-Reply-To: <27096.patch.15ae2cbeea34@nixpkgs.nixlore.dev>
References: <27096@nixpkgs.nixlore.dev> <27096.patch.15ae2cbeea34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27096#discussion_r125440444
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/maxx/default.nix b/pkgs/desktops/maxx/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +    license = licenses.free;
> +    maintainers = [ maintainers.gnidorah ];
> +    platforms = ["x86_64-linux"];
> +    hydraPlatforms = [];
> +    longDescription = ''
> +      The MaXX Interactive Desktop a.k.a. The MaXX Desktop is the continuation
> +      of the 5dwm.org implementation released many years back.  So don’t be
> +      mistaken, there is only one implementation of the SGI Desktop on Linux.

This is fairly confusing for someone who has no idea what this sub culture is about. If you want to say this is not some official implementation, then use the word "official" somewhere to stress that this isn't that.
