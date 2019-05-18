From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] ephemeral: init at 5.1.0
Date: Sat, 18 May 2019 18:28:26 +0000
Message-ID: <61665.rc285351883@nixpkgs.nixlore.dev>
In-Reply-To: <61665.rc285348236@nixpkgs.nixlore.dev>
References: <61665@nixpkgs.nixlore.dev> <61665.rc285348236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61665#discussion_r285351883
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/ephemeral/default.nix b/pkgs/applications/networking/browsers/ephemeral/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    sha256 = "1wfrbbdw429q2mkycn87fhci0jidcsflk5f2lbzfzccbcs8msffz";
> +  };
> +
> +  nativeBuildInputs = [
> +    desktop-file-utils
> +    gettext
> +    hicolor-icon-theme
> +    libgee

yeah this expression needs to be identical to https://github.com/NixOS/nixpkgs/pull/57246/files but with `python3` as native.
