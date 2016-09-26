From: "kampfschlaefer" <kampfschlaefer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/59] Reworking test infrastructure
Date: Mon, 26 Sep 2016 10:00:28 +0000
Message-ID: <18142.rc80443147@nixpkgs.nixlore.dev>
In-Reply-To: <18142.patch.3d5b5544f8b3@nixpkgs.nixlore.dev>
References: <18142@nixpkgs.nixlore.dev> <18142.patch.3d5b5544f8b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18142#discussion_r80443147
X-GitHub-Login: kampfschlaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/avahi-daemon.nix b/nixos/modules/services/networking/avahi-daemon.nix
> @@ -204,4 +204,8 @@ in
>  
>    };
>  
> +  meta.tests = {
> +    "avahi" = ./tests/avahi.nix;

This is inconsistent with the rest of the attributes where the test-name is without quotation.
