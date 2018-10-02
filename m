From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] slic3r-prusa3d: 1.40.1 -> 1.41.0
Date: Tue, 02 Oct 2018 07:35:20 +0000
Message-ID: <44077.rc221848783@nixpkgs.nixlore.dev>
In-Reply-To: <44077.rc221732604@nixpkgs.nixlore.dev>
References: <44077@nixpkgs.nixlore.dev> <44077.rc221732604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44077#discussion_r221848783
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/slic3r/prusa3d.nix b/pkgs/applications/misc/slic3r/prusa3d.nix
> @@ -33,21 +33,25 @@ let
> [...]
>      cmake
>      curl
> -    perl
> -    makeWrapper
>      eigen
>      glew
> +    gtest
> +    makeWrapper

I have moved them, as well as cmake. I'm not sure though if this is the cause for failing on aarch64.
