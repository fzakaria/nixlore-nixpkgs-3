From: "grp" <grp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] xcbuild: add wrapper
Date: Sat, 05 Nov 2016 07:21:54 +0000
Message-ID: <16540.rc86659835@nixpkgs.nixlore.dev>
In-Reply-To: <16540.rc86659781@nixpkgs.nixlore.dev>
References: <16540@nixpkgs.nixlore.dev> <16540.rc86659781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16540#discussion_r86659835
X-GitHub-Login: grp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/xcbuild/platform.nix b/pkgs/development/tools/xcbuild/platform.nix
> @@ -0,0 +1,604 @@
> [...]
> +    Type = "Platform";
> +  };
> +
> +  Version = {
> +    ProjectName = "OSXPlatformSupport";
> +  };
> +
> +  PackageTypes = [

Hard to say — I think they're more part of the `.platform` than the build system that xcbuild provides. But there might be a way to have them as like templates to build off of?
