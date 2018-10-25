From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Package modem-manager-gui
Date: Thu, 25 Oct 2018 04:24:47 +0000
Message-ID: <48959.rc228030937@nixpkgs.nixlore.dev>
In-Reply-To: <48959.rc227773941@nixpkgs.nixlore.dev>
References: <48959@nixpkgs.nixlore.dev> <48959.rc227773941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48959#discussion_r228030937
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/modem-manager-gui/default.nix b/pkgs/applications/networking/modem-manager-gui/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  src = fetchhg {
> +    url = https://linuxonly@bitbucket.org/linuxonly/modem-manager-gui;
> +    rev = "8bcf842";
> +    sha256 = "04p08gzvi068bd3slbnaghajwzp4h5jacib640k5shngqimkl84p";
> +  };
> +
> +  buildInputs = [

Meson is the preferred build system. What issues are you encountering specifically?
