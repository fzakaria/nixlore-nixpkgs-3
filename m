From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curlcpp: 20160901 -> 1.0
Date: Sat, 22 Apr 2017 14:07:22 +0000
Message-ID: <25104.rc112810462@nixpkgs.nixlore.dev>
In-Reply-To: <25104.patch.245021cade3b@nixpkgs.nixlore.dev>
References: <25104@nixpkgs.nixlore.dev> <25104.patch.245021cade3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25104#discussion_r112810462
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/curlcpp/default.nix b/pkgs/development/libraries/curlcpp/default.nix
> @@ -1,13 +1,14 @@
> [...]
> +  version = "1.0";
>  
>    src = fetchFromGitHub {
>      owner = "JosephP91";
>      repo = "curlcpp";
> -    rev = "f3c5499b312ba649b87f205e8c1f771958227a05";
> -    sha256 = "0mwj5ghr04s6n3dkm50gp1aj0k30k3g4jkhhvq28vbqa0rmkyxk7";
> +    rev = "bf0b97d48c4b17e5dc96ddfa0eabd4c2c9a74b21";

You can refer to tags as well, which is preferable if there is one associated with the release.
