From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Mark broken master
Date: Fri, 17 Apr 2020 10:09:40 +0000
Message-ID: <85417.rc410126820@nixpkgs.nixlore.dev>
In-Reply-To: <85417.patch.71f0413cf430@nixpkgs.nixlore.dev>
References: <85417@nixpkgs.nixlore.dev> <85417.patch.71f0413cf430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85417#discussion_r410126820
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/act/default.nix b/pkgs/development/tools/misc/act/default.nix
> @@ -20,5 +20,6 @@ buildGoModule rec {
>      homepage = "https://github.com/nektos/act";
>      license = licenses.mit;
>      maintainers = with maintainers; [ filalex77 ];
> +    broken = true;

I also repaired this one quiet recently.
Should be not broken as well.
