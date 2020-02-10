From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: add framework doc
Date: Mon, 10 Feb 2020 03:23:57 +0000
Message-ID: <78719.rc376854878@nixpkgs.nixlore.dev>
In-Reply-To: <78719.rc372328423@nixpkgs.nixlore.dev>
References: <78719@nixpkgs.nixlore.dev> <78719.rc372328423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78719#discussion_r376854878
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/dotnet.section.md b/doc/languages-frameworks/dotnet.section.md
> @@ -0,0 +1,75 @@
> [...]
> +
> +## dotnet-sdk vs dotnetCorePackages.sdk
> +
> +The `dotnetCorePackages.sdk_X_Y` is preferred over the old dotnet-sdk as both major and minor version are very important for a dotnet environment. If a given minor version isn't present (or was changed), then this will likely break your ability to build a project.
> +
> +## dotnetCorePackages.sdk vs dotnetCorePackages.netcore vs dotnetCorePackages.aspnetcore
> +
> +The `dotnetCorePackages.sdk` contains both runtimes and sdk for every framework of a given version. The `netcore` and `aspnetcore` packages are meant to serve as minimal runtimes to deploy alongside already build applications.

changed
