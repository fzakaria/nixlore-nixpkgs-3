From: "neilmayhew" <neilmayhew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix build for gimp-with-plugins against exiv2 0.27.1
Date: Fri, 12 Jul 2019 18:28:47 +0000
Message-ID: <64607.rc303099331@nixpkgs.nixlore.dev>
In-Reply-To: <64607.rc302333151@nixpkgs.nixlore.dev>
References: <64607@nixpkgs.nixlore.dev> <64607.rc302333151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64607#discussion_r303099331
X-GitHub-Login: neilmayhew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/ufraw/default.nix b/pkgs/applications/graphics/ufraw/default.nix
> @@ -13,6 +13,17 @@ stdenv.mkDerivation rec {
>      sha256 = "0pm216pg0vr44gwz9vcvq3fsf8r5iayljhf5nis2mnw7wn6d5azp";
>    };
>  
> +  patches = [

@gloaming Done. The URLs are:

* https://sourceforge.net/p/ufraw/bugs/_discuss/thread/c0761df338/a2d4/attachment/0001-Change-use-of-header-files.patch
* https://sourceforge.net/p/ufraw/bugs/_discuss/thread/c0761df338/a2d4/attachment/0002-Use-symbolic-error-code.patch

Not as tidy as before, but I don't think SourceForge provides a way to modify attachments in the issue description. I had to do it by attaching the new files to a comment.
