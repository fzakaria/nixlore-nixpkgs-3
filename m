From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lightdm: allow cursor theme customisation. [WIP]
Date: Sun, 21 May 2017 21:59:45 +0000
Message-ID: <25974.rc117644111@nixpkgs.nixlore.dev>
In-Reply-To: <25974.patch.48375af7c495@nixpkgs.nixlore.dev>
References: <25974@nixpkgs.nixlore.dev> <25974.patch.48375af7c495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25974#discussion_r117644111
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/display-managers/lightdm-gtk-greeter/default.nix b/pkgs/applications/display-managers/lightdm-gtk-greeter/default.nix
> @@ -24,6 +23,7 @@ stdenv.mkDerivation rec {
>        url = "https://588764.bugs.gentoo.org/attachment.cgi?id=442616";
>        sha256 = "0r383kjkvq9yanjc1lk878xc5g8993pjgxylqhhjb5rkpi1mbfsv";
>      })
> +    ./cursors.patch

Can you also submit this patch to upstream?
