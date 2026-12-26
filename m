From: "alorans" <alorans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bisq2: 2.1.14 -> 2.1.16
Date: Sat, 26 Dec 2026 05:44:44 +0000
Message-ID: <592171.rc5059058214@nixpkgs.nixlore.dev>
In-Reply-To: <592171.rc5051871360@nixpkgs.nixlore.dev>
References: <592171@nixpkgs.nixlore.dev> <592171.rc5051871360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592171#discussion_r5059058214
X-GitHub-Login: alorans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bisq2/package.nix b/pkgs/by-name/bi/bisq2/package.nix
> @@ -9,24 +9,28 @@
> [...]
> +  libz,
>  }:
>  
>  let
> -  version = "2.1.14";
> +  version = "2.1.16";
>  
>    jdk = zulu25.override { enableJavaFX = true; };

Ok I made a PR to update zulu instead which is what I should have done probably anyway https://github.com/NixOS/nixpkgs/pull/607526
