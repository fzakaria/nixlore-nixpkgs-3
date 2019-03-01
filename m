From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/nextcloud: Update recommended nginx settings
Date: Fri, 01 Mar 2019 09:03:18 +0000
Message-ID: <56496.rc261524010@nixpkgs.nixlore.dev>
In-Reply-To: <56496.rc261469652@nixpkgs.nixlore.dev>
References: <56496@nixpkgs.nixlore.dev> <56496.rc261469652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56496#discussion_r261524010
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -360,7 +361,7 @@ in {
>  
>        services.phpfpm = {
>          phpOptions = phpOptionsExtensions;

@aanderse If I understand correctly both `phpOptions` and `phpPackage` can be moved to the pool right?
