From: "tazjin" <tazjin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] age: 1.0.0-beta2 -> git-2020-03-25
Date: Sat, 18 Apr 2020 13:43:21 +0000
Message-ID: <85482.rc410700145@nixpkgs.nixlore.dev>
In-Reply-To: <85482.patch.8a5fa6531f87@nixpkgs.nixlore.dev>
References: <85482@nixpkgs.nixlore.dev> <85482.patch.8a5fa6531f87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85482#discussion_r410700145
X-GitHub-Login: tazjin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/age/default.nix b/pkgs/tools/security/age/default.nix
> @@ -2,9 +2,9 @@
>  
>  buildGoModule rec {
>    pname = "age";
> -  version = "1.0.0-beta2";
> +  version = "2020-03-25";

Let's include a `master-` or similar prefix here to make it clearer what version this is, otherwise LGTM.
