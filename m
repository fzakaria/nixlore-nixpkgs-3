From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ranger: add video and pdf preview options
Date: Sat, 05 Oct 2019 09:39:54 +0000
Message-ID: <70432.rc331740806@nixpkgs.nixlore.dev>
In-Reply-To: <70432.patch.a8014460a67d@nixpkgs.nixlore.dev>
References: <70432@nixpkgs.nixlore.dev> <70432.patch.a8014460a67d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70432#discussion_r331740806
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ranger/default.nix b/pkgs/applications/misc/ranger/default.nix
> @@ -1,9 +1,13 @@
>  { stdenv, lib, fetchFromGitHub, python3Packages, file, less, highlight
> -, imagePreviewSupport ? true, w3m ? null}:
> +, imagePreviewSupport ? true, w3m ? null
> +, pdfPreviewSupport ? true, poppler_utils ? null

It'd be great if you could add support for `mutool` too, we already do this for text previews. I'll open an issue on this over at ranger/ranger.
