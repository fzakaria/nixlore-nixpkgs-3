From: "afldcr" <afldcr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polybar: fixes issue #28387
Date: Tue, 22 Aug 2017 16:44:24 +0000
Message-ID: <28441.rc134537393@nixpkgs.nixlore.dev>
In-Reply-To: <28441.patch.0773416b837c@nixpkgs.nixlore.dev>
References: <28441@nixpkgs.nixlore.dev> <28441.patch.0773416b837c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28441#discussion_r134537393
X-GitHub-Login: afldcr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/polybar/default.nix b/pkgs/applications/misc/polybar/default.nix
> @@ -39,6 +39,12 @@ stdenv.mkDerivation rec {
>        maintainers = [ maintainers.afldcr ];
>        platforms = platforms.unix;
>      };

Can we put a comment above this to mark that this patch should be removed at the next release? It makes it a bit easier on myself as I can't test locally at the moment-- my Linux box is out of commission.
