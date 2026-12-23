From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] music-assistant: 2.10.6 -> 2.11.1
Date: Wed, 23 Dec 2026 19:50:55 +0000
Message-ID: <606534.rc5037826460@nixpkgs.nixlore.dev>
In-Reply-To: <606534.rc5036738006@nixpkgs.nixlore.dev>
References: <606534@nixpkgs.nixlore.dev> <606534.rc5036738006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606534#discussion_r5037826460
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/ledfx/package.nix b/pkgs/by-name/le/ledfx/package.nix
> @@ -19,6 +19,8 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
>    pythonRelaxDeps = true;
>  
>    pythonRemoveDeps = [
> +    # aiosendspin 14 is not compatible with the app

Maybe we need to add versioned attributes for aiosendspin 🤔
