From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ZNC: 1.6.2 -> 1.6.3, push 2015-12-07 -> 2016-07-28, module refactor
Date: Sat, 15 Oct 2016 18:51:06 +0000
Message-ID: <17394.rc83537827@nixpkgs.nixlore.dev>
In-Reply-To: <17394.rc83537817@nixpkgs.nixlore.dev>
References: <17394@nixpkgs.nixlore.dev> <17394.rc83537817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17394#discussion_r83537827
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/znc/modules.nix b/pkgs/applications/networking/znc/modules.nix
> @@ -95,13 +95,13 @@ in rec {
>  
>    push = zncDerivation rec {
>      name = "znc-push-${version}";
> -    version = "git-2015-12-07";
> +    version = "git-2016-07-28";
>      module_name = "push";
>  
>      src = fetchgit {

Apart from that the rest looks good to me.
