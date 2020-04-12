From: "ElXreno" <ElXreno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chromium-vaapi: init
Date: Sun, 12 Apr 2020 13:49:26 +0000
Message-ID: <85076.rc407200974@nixpkgs.nixlore.dev>
In-Reply-To: <85076.rc407200514@nixpkgs.nixlore.dev>
References: <85076@nixpkgs.nixlore.dev> <85076.rc407200514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85076#discussion_r407200974
X-GitHub-Login: ElXreno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18718,6 +18718,8 @@ in
>  
>    chromium = callPackage ../applications/networking/browsers/chromium (config.chromium or {});
>  
> +  chromiumVaapi = chromium.override { useVaapi = true; };

If I name this as `chromiumWihVaapi`, package will be named like `chromiumWithVaapi` and in my opinion is wrong. In other distributives it named like `chromium-vaapi`.
