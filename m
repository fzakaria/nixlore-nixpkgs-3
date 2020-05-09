From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] espanso: init at 0.6.3
Date: Sat, 09 May 2020 18:28:39 +0000
Message-ID: <86495.rc422529707@nixpkgs.nixlore.dev>
In-Reply-To: <86495.patch.6f460a74a175@nixpkgs.nixlore.dev>
References: <86495@nixpkgs.nixlore.dev> <86495.patch.6f460a74a175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86495#discussion_r422529707
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/espanso/default.nix b/pkgs/applications/office/espanso/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  doCheck = false;
> +
> +  meta = with stdenv.lib; {
> +    description = "Cross-platform Text Expander written in Rust";
> +    homepage = "https://espanso.org";
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ kimat ];
> +    platforms = platforms.all;

Are you sure about this?
