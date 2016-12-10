From: "uralbash" <uralbash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vscode: 1.6.1 -> 1.7.2
Date: Sat, 10 Dec 2016 07:11:17 +0000
Message-ID: <21033.rc91830609@nixpkgs.nixlore.dev>
In-Reply-To: <21033.patch.35fd4dfe2884@nixpkgs.nixlore.dev>
References: <21033@nixpkgs.nixlore.dev> <21033.patch.35fd4dfe2884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21033#discussion_r91830609
X-GitHub-Login: uralbash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/default.nix b/pkgs/applications/editors/vscode/default.nix
> @@ -2,20 +2,21 @@
> [...]
>  
>    urlStr = if stdenv.system == "i686-linux" then
> -        urlBase + "code-stable-code_${version}-1476372351_i386.tar.gz"
> +        urlBase + "code-stable-code_${version}-1479767514_i386.tar.gz"
>        else if stdenv.system == "x86_64-linux" then
> -        urlBase + "code-stable-code_${version}-1476373175_amd64.tar.gz"
> +        urlBase + "code-stable-code_${version}-1479766213_amd64.tar.gz"
> +

extra line not needed
