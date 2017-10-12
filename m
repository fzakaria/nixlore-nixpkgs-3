From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update CODEOWNERS to use darwin-maintainers team
Date: Thu, 12 Oct 2017 05:59:31 +0000
Message-ID: <30341.rc144200021@nixpkgs.nixlore.dev>
In-Reply-To: <30341.patch.b28bd2a81ff1@nixpkgs.nixlore.dev>
References: <30341@nixpkgs.nixlore.dev> <30341.patch.b28bd2a81ff1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30341#discussion_r144200021
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
> @@ -35,9 +35,8 @@ pkgs/applications/science/math/R @peti
>  pkgs/development/r-modules       @peti
>  
>  # Darwin-related
> -pkgs/stdenv/darwin/*    @copumpkin @LnL7
> -pkgs/os-specific/darwin/*       @LnL7
> -pkgs/os-specific/darwin/apple-source-releases/* @copumpkin
> +/pkgs/stdenv/darwin/             @org/darwin-maintainers
> +/pkgs/os-specific/darwin/        @org/darwin-maintainers

```/``` will include all subdirs and files AFAICT
