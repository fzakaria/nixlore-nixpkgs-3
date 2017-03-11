From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] VirtualBox: 5.1.14 -> 5.1.16
Date: Sat, 11 Mar 2017 12:27:29 +0000
Message-ID: <23687.rc105532389@nixpkgs.nixlore.dev>
In-Reply-To: <23687.patch.fe70826fc9cb@nixpkgs.nixlore.dev>
References: <23687@nixpkgs.nixlore.dev> <23687.patch.fe70826fc9cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23687#discussion_r105532389
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/virtualbox/default.nix b/pkgs/applications/virtualization/virtualbox/default.nix
> @@ -20,8 +20,8 @@ let
>  
>    extpack = "baddb7cc49224ecc1147f82d77fce2685ac39941ac9b0aac83c270dd6570ea85";
>    extpackRev = 112924;

Please update these too: 
```
extpack = "02f73xxx8vk7g2ym26h6x9id088kff1256y9jbhmn0dz2qb72f58";
extpackRev = 113841;
```
