From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OpenSC: 0.19.0 -> 0.20.0
Date: Sun, 29 Dec 2019 23:22:52 +0000
Message-ID: <76666.rc361878512@nixpkgs.nixlore.dev>
In-Reply-To: <76666.patch.2300d96921df@nixpkgs.nixlore.dev>
References: <76666@nixpkgs.nixlore.dev> <76666.patch.2300d96921df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76666#discussion_r361878512
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/opensc/default.nix b/pkgs/tools/security/opensc/default.nix
> @@ -7,33 +7,15 @@
> [...]
> +  version = "0.20.0";
>  
>    src = fetchFromGitHub {
>      owner = "OpenSC";
>      repo = "OpenSC";
> -    rev = version;
> -    sha256 = "10575gb9l38cskq7swyjp0907wlziyxg4ppq33ndz319dsx69d87";
> +    rev = "45e29056ccde422e70ed3585084a7f150c632515";

Please keep this line unchanged, so reviewers can be sure that the right tag is used.
