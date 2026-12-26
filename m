From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] livedl: fix version
Date: Sat, 26 Dec 2026 19:22:31 +0000
Message-ID: <606068.rc5062385047@nixpkgs.nixlore.dev>
In-Reply-To: <606068.rc5062029454@nixpkgs.nixlore.dev>
References: <606068@nixpkgs.nixlore.dev> <606068.rc5062029454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606068#discussion_r5062385047
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/livedl/package.nix b/pkgs/by-name/li/livedl/package.nix
> @@ -6,7 +6,7 @@
>  
>  buildGoModule {
>    pname = "livedl";
> -  version = "unstable-2021-05-16";
> +  version = "20181215.35-unstable-2021-05-16";

Oh i did forgot about that "or applies versionless tags like `latest` or `YYYY-MM-DD-Build`". Thanks! That answer my disliking of the pattern, and we have a couple instance to fix in nixpkgs! :)
