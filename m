From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uberwriter: renamed to apostrophe
Date: Tue, 31 Mar 2020 13:03:37 +0000
Message-ID: <83503.rc400895257@nixpkgs.nixlore.dev>
In-Reply-To: <83503.rc400821995@nixpkgs.nixlore.dev>
References: <83503@nixpkgs.nixlore.dev> <83503.rc400821995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83503#discussion_r400895257
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18582,6 +18578,10 @@ in
>  
>    appeditor = callPackage ../applications/misc/appeditor { };
>  
> +  apostrophe = callPackage ../applications/editors/apostrophe {

I'm not sure. `uberwriter` never entered a NixOS main release, so it only breaks for users `nixos-unstable`. I'm not sure if it is common practice to add an alias in this situation.
