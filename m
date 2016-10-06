From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] lxqt: init at 0.11
Date: Thu, 06 Oct 2016 09:57:38 +0000
Message-ID: <19212.rc82153889@nixpkgs.nixlore.dev>
In-Reply-To: <19212.patch.49bb8488163d@nixpkgs.nixlore.dev>
References: <19212@nixpkgs.nixlore.dev> <19212.patch.49bb8488163d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19212#discussion_r82153889
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13702,8 +13702,6 @@ in
>  
>    pcmanfm = callPackage ../applications/misc/pcmanfm { };
>  
> -  pcmanfm-qt = callPackage ../applications/misc/pcmanfm-qt { };
> -

Please add `pcmanfm-qt = lxde.pcmanfm-qt;` to keep old user configs working.
