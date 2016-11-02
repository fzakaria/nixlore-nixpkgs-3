From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] xcbuild: add wrapper
Date: Wed, 02 Nov 2016 04:44:56 +0000
Message-ID: <16540.rc86072707@nixpkgs.nixlore.dev>
In-Reply-To: <16540.rc84536161@nixpkgs.nixlore.dev>
References: <16540@nixpkgs.nixlore.dev> <16540.rc84536161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16540#discussion_r86072707
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/xcbuild/platform.nix b/pkgs/development/tools/xcbuild/platform.nix
> @@ -0,0 +1,578 @@
> [...]
> +        };
> +        ProductReference = {
> +            FileType = "compiled.mach-o.executable";
> +            Name = "$(EXECUTABLE_NAME)";
> +            IsLaunchable = "YES";
> +        };
> +    }
> +    {   Type = "PackageType";

Yeah, so all of these aren't included right now in xcbuild. But it might be added later.
