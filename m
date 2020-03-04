From: "aaronjanse" <aaronjanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ulauncher: 4.4.0.r1 -> 5.6.1
Date: Wed, 04 Mar 2020 02:14:00 +0000
Message-ID: <81207.rc387412005@nixpkgs.nixlore.dev>
In-Reply-To: <81207.rc387409357@nixpkgs.nixlore.dev>
References: <81207@nixpkgs.nixlore.dev> <81207.rc387409357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81207#discussion_r387412005
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ulauncher/default.nix b/pkgs/applications/misc/ulauncher/default.nix
> @@ -63,6 +70,7 @@ python27Packages.buildPythonApplication rec  {
>  
>    patches = [
>      ./fix-path.patch
> +    ./fix-permissions.patch

https://github.com/Ulauncher/Ulauncher/pull/523
