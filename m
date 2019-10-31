From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flow: 0.110.0 -> 0.111.0
Date: Thu, 31 Oct 2019 04:28:20 +0000
Message-ID: <72336.rc340956090@nixpkgs.nixlore.dev>
In-Reply-To: <72336.patch.5f8269701f98@nixpkgs.nixlore.dev>
References: <72336@nixpkgs.nixlore.dev> <72336.patch.5f8269701f98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72336#discussion_r340956090
X-GitHub-Login: jonringer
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

```suggestion
    rev    = "v${version}";
```
