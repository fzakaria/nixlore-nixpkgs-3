From: "lucafavatella" <lucafavatella@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: Updating android sdk and related tools to version 26.
Date: Sun, 08 Mar 2020 14:33:26 +0000
Message-ID: <36112.rc389374824@nixpkgs.nixlore.dev>
In-Reply-To: <36112.patch.b608f49f8f53@nixpkgs.nixlore.dev>
References: <36112@nixpkgs.nixlore.dev> <36112.patch.b608f49f8f53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36112#discussion_r389374824
X-GitHub-Login: lucafavatella
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/sources.nix b/pkgs/development/mobile/androidenv/sources.nix
> @@ -148,4 +148,15 @@ in
>      };
>    };
>  
> +  source_26 = buildSource {

Seems superseded in current master branch: https://github.com/NixOS/nixpkgs/blob/d7a68e9bce3ceb302aa12e4339cce119575cbd33/pkgs/development/mobile/androidenv/generated/packages.nix#L1840-L1850
