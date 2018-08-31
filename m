From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eternal-terminal: 4.1.2 -> 5.1.0
Date: Fri, 31 Aug 2018 14:53:19 +0000
Message-ID: <45834.rc214380085@nixpkgs.nixlore.dev>
In-Reply-To: <45834.rc214251202@nixpkgs.nixlore.dev>
References: <45834@nixpkgs.nixlore.dev> <45834.rc214251202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45834#discussion_r214380085
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/eternal-terminal/default.nix b/pkgs/tools/networking/eternal-terminal/default.nix
> @@ -2,13 +2,13 @@
> [...]
>    name = "eternal-terminal-${version}";
> -  version = "4.1.2";
> +  version = "5.1.0";
>  
>    src = fetchFromGitHub {
>      owner = "MisterTea";
>      repo = "EternalTCP";
>      rev = "refs/tags/et-v${version}";

I can't remember the particular reason I do it. Was it perhaps that `fetchgit` doesn't work without `refs/tags/`? Maybe it's a habit...
