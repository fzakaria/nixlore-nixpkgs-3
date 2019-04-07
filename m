From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] add patchwork
Date: Sun, 07 Apr 2019 20:48:09 +0000
Message-ID: <59111.rc272851382@nixpkgs.nixlore.dev>
In-Reply-To: <59111.patch.6600f3a89b1b@nixpkgs.nixlore.dev>
References: <59111@nixpkgs.nixlore.dev> <59111.patch.6600f3a89b1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59111#discussion_r272851382
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/social/patchwork/default.nix b/pkgs/applications/social/patchwork/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  meta = with stdenv.lib; {
> +    description = "A decentralized messaging and sharing app built on top of Secure Scuttlebutt (SSB).";
> +    longDescription = ''
> +      sea-slang for gossip - a scuttlebutt is basically a watercooler on a ship.
> +    '';
> +    homepage = https://www.scuttlebutt.nz/;
> +    license = licenses.agpl3;
> +    maintainers = with maintainers; [ thedavidmeister ];

You will need to add yourself to `maintainers/maintainer-list.nix`; this is why "This PR breaks listing of package outputs after merging".
