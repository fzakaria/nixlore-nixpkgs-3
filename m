From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwupd: Fix daemon config not being found
Date: Wed, 17 Oct 2018 01:09:09 +0000
Message-ID: <48427.rc225754583@nixpkgs.nixlore.dev>
In-Reply-To: <48427.patch.6af44f4d9196@nixpkgs.nixlore.dev>
References: <48427@nixpkgs.nixlore.dev> <48427.patch.6af44f4d9196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48427#discussion_r225754583
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/firmware/fwupd/default.nix b/pkgs/os-specific/linux/firmware/fwupd/default.nix
> @@ -36,6 +36,7 @@ in stdenv.mkDerivation {
>    LC_ALL = "en_US.UTF-8"; # For po/make-images
>  
>    patches = [
> +    # https://github.com/hughsie/fwupd/issues/800

@jtojnar Like this?
