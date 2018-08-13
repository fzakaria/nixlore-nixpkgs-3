From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xsecurelock: git-2018-07-10 -> 1.0
Date: Mon, 13 Aug 2018 23:15:48 +0000
Message-ID: <44998.rc209787901@nixpkgs.nixlore.dev>
In-Reply-To: <44998.rc209783546@nixpkgs.nixlore.dev>
References: <44998@nixpkgs.nixlore.dev> <44998.rc209783546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44998#discussion_r209787901
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/xsecurelock/default.nix b/pkgs/tools/X11/xsecurelock/default.nix
> @@ -3,13 +3,14 @@
> [...]
> +  version = "1.0";
>  
>    src = fetchFromGitHub {
>      owner = "google";
>      repo = "xsecurelock";
> -    rev = "0fa0d7dd87a4cc4bdb402323f95c3fcacc6f5049";
> -    sha256 = "071b3gslszql1mgabs53r82jgbk9mn263m5v6adskfxbkamks8g0";
> +    rev = "c11afd6688518eaa657f35e74316c4ed741e8bf9";

We prefer to use version tags by default for easier updating and better readability. If we experience problems with moving tags for a particular package we switch it to git revisions later.
