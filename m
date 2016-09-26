From: "kampfschlaefer" <kampfschlaefer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/59] Reworking test infrastructure
Date: Mon, 26 Sep 2016 10:00:47 +0000
Message-ID: <18142.rc80443221@nixpkgs.nixlore.dev>
In-Reply-To: <18142.patch.f233a8b46197@nixpkgs.nixlore.dev>
References: <18142@nixpkgs.nixlore.dev> <18142.patch.f233a8b46197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18142#discussion_r80443221
X-GitHub-Login: kampfschlaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/cjdns.nix b/nixos/modules/services/networking/cjdns.nix
> @@ -263,4 +263,8 @@ in
>  
>    };
>  
> +  meta.tests = {
> +    "cjdns" = ./tests/cjdns.nix;

This is also inconsistent with the rest of the attributes where the test-name is without quotation.
