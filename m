From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ulauncher: init at 4.4.0.r1
Date: Mon, 18 Mar 2019 21:28:14 +0000
Message-ID: <57859.rc266649322@nixpkgs.nixlore.dev>
In-Reply-To: <57859.patch.a9a03c707388@nixpkgs.nixlore.dev>
References: <57859@nixpkgs.nixlore.dev> <57859.patch.a9a03c707388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57859#discussion_r266649322
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ulauncher/default.nix b/pkgs/applications/misc/ulauncher/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +python27Packages.buildPythonApplication rec  {
> +  pname = "ulauncher";
> +
> +  versionNumber = "4.3.2";
> +  version = "${versionNumber}.r8";
> +
> +  src = fetchurl {

This archive won't be stable because github archives are generated.

So you should use `fetchFromGitHub`.
