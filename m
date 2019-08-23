From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usbguard-nox: init at 0.7.4
Date: Fri, 23 Aug 2019 13:35:20 +0000
Message-ID: <63539.rc317134057@nixpkgs.nixlore.dev>
In-Reply-To: <63539.patch.f2ea45461767@nixpkgs.nixlore.dev>
References: <63539@nixpkgs.nixlore.dev> <63539.patch.f2ea45461767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63539#discussion_r317134057
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/usbguard/default.nix b/pkgs/os-specific/linux/usbguard/default.nix
> @@ -23,10 +26,9 @@ stdenv.mkDerivation rec {
>    };
>  
>    nativeBuildInputs = [
> -    libxslt
> -    asciidoctor

Were `asciidoctor` and `pandoc` just not being used?
