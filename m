From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cawbird: init at 1.0.1, replace corebird
Date: Tue, 01 Oct 2019 19:40:35 +0000
Message-ID: <70168.rc330239012@nixpkgs.nixlore.dev>
In-Reply-To: <70168.rc330168872@nixpkgs.nixlore.dev>
References: <70168@nixpkgs.nixlore.dev> <70168.rc330168872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70168#discussion_r330239012
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cawbird/default.nix b/pkgs/applications/networking/cawbird/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  meta = {
> +    description = "Native GTK Twitter client for the Linux desktop";
> +    longDescription = "Cawbird is a modern, easy and fun Twitter client. Fork of the discontinued Corebird.";
> +    homepage = https://corebird.baedert.org/;
> +    license = stdenv.lib.licenses.gpl3;
> +    platforms = stdenv.lib.platforms.linux;
> +    maintainers = with stdenv.lib.maintainers; [ jonafato schmittlauch ];

That's his choice. As I based this nix expression on the one for Corebird where he is the maintainer, I'd assume that he's also interested in maintaining the continuation fork.

On the other hand the project has been non-functional since the beginning of this year, so he might have lost interest.

@jonafato
