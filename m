From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/nextcloud: Update recommended nginx settings
Date: Fri, 01 Mar 2019 03:30:26 +0000
Message-ID: <56496.rc261469652@nixpkgs.nixlore.dev>
In-Reply-To: <56496.patch.390b6108a2cd@nixpkgs.nixlore.dev>
References: <56496@nixpkgs.nixlore.dev> <56496.patch.390b6108a2cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56496#discussion_r261469652
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -360,7 +361,7 @@ in {
>  
>        services.phpfpm = {
>          phpOptions = phpOptionsExtensions;

If you don't mind would you consider moving this line *into* the pool? See https://github.com/NixOS/nixpkgs/pull/55742 for details.
