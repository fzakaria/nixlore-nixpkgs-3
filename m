From: "thedavidmeister" <thedavidmeister@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] add patchwork
Date: Fri, 03 May 2019 12:13:14 +0000
Message-ID: <59111.rc280750929@nixpkgs.nixlore.dev>
In-Reply-To: <59111.rc280532447@nixpkgs.nixlore.dev>
References: <59111@nixpkgs.nixlore.dev> <59111.rc280532447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59111#discussion_r280750929
X-GitHub-Login: thedavidmeister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/ssb/patchwork/default.nix b/pkgs/applications/networking/ssb/patchwork/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    description = "A decentralized messaging and sharing app built on top of Secure Scuttlebutt (SSB).";
> +    longDescription = ''
> +      sea-slang for gossip - a scuttlebutt is basically a watercooler on a ship.
> +    '';
> +    homepage = https://www.scuttlebutt.nz/;
> +    license = licenses.agpl3;
> +    maintainers = with maintainers; [ thedavidmeister ];
> +    platforms = [ "x86_64-linux" ];

i did try to do node2nix and similar, and asked on #nixos IRC a few times for help, and someone else in ssb did try as well..

it's too hard for beginners to get node working

can we get the AppImage in for linux and then if someone more knowledgeable wants to get the electron app building cross-platform they can?
