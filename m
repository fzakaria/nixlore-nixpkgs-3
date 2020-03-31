From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uberwriter: renamed to apostrophe
Date: Tue, 31 Mar 2020 10:57:44 +0000
Message-ID: <83503.rc400821995@nixpkgs.nixlore.dev>
In-Reply-To: <83503.patch.db9a868fe6bd@nixpkgs.nixlore.dev>
References: <83503@nixpkgs.nixlore.dev> <83503.patch.db9a868fe6bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83503#discussion_r400821995
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18582,6 +18578,10 @@ in
>  
>    appeditor = callPackage ../applications/misc/appeditor { };
>  
> +  apostrophe = callPackage ../applications/editors/apostrophe {

Maybe this should get an entry in `pkgs/top-level/aliases.nix`?
