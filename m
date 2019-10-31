From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flow: 0.110.0 -> 0.111.0
Date: Thu, 31 Oct 2019 11:38:15 +0000
Message-ID: <72336.rc341089247@nixpkgs.nixlore.dev>
In-Reply-To: <72336.rc340956090@nixpkgs.nixlore.dev>
References: <72336@nixpkgs.nixlore.dev> <72336.rc340956090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72336#discussion_r341089247
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/flow/default.nix b/pkgs/development/tools/analysis/flow/default.nix
> @@ -2,13 +2,13 @@
> [...]
>    pname = "flow";
> -  version = "0.110.0";
> +  version = "0.111.0";
>  
>    src = fetchFromGitHub {
>      owner  = "facebook";
>      repo   = "flow";
>      rev    = "refs/tags/v${version}";

upstream has branches with the same name of the tags https://github.com/facebook/flow/branches, I'd prefer be explicit here to avoid accidentally resolving to a branch.
