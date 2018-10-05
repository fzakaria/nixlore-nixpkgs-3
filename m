From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostscript: fix icc profile validation
Date: Fri, 05 Oct 2018 10:07:53 +0000
Message-ID: <47903.rc222956267@nixpkgs.nixlore.dev>
In-Reply-To: <47903.rc222905889@nixpkgs.nixlore.dev>
References: <47903@nixpkgs.nixlore.dev> <47903.rc222905889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47903#discussion_r222956267
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/ghostscript/default.nix b/pkgs/misc/ghostscript/default.nix
> @@ -46,6 +46,7 @@ stdenv.mkDerivation rec {
>    patches = [
>      ./urw-font-files.patch
>      ./doc-no-ref.diff
> +    ./0001-For-ICC-profile-validation-have-cups-id-iteself-as-D.patch

Add the source url in the commit message and state that it must be included into nixpkgs due to invalid characters.
