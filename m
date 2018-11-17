From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pakcs: 2.0.2-b9 -> 2.0.2
Date: Sat, 17 Nov 2018 10:00:35 +0000
Message-ID: <50487.rc234403244@nixpkgs.nixlore.dev>
In-Reply-To: <50487.patch.7142a3a8ec3a@nixpkgs.nixlore.dev>
References: <50487@nixpkgs.nixlore.dev> <50487.patch.7142a3a8ec3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50487#discussion_r234403244
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/pakcs/default.nix b/pkgs/development/compilers/pakcs/default.nix
> @@ -6,9 +6,11 @@
>  let
>    name = "pakcs-2.0.2";
>  
> +  # Don't switch to development release without a reason, because its
> +  # source updates without version bump. Prefer current release instead.

Apparently it was also `2.0.2` before so what did change here?
