From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use https addresses where possible
Date: Sun, 29 Oct 2017 10:16:37 +0000
Message-ID: <30906.rc147576484@nixpkgs.nixlore.dev>
In-Reply-To: <30906.r72692997@nixpkgs.nixlore.dev>
References: <30906@nixpkgs.nixlore.dev> <30906.r72692997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30906#discussion_r147576484
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/eclipse/build-eclipse.nix b/pkgs/applications/editors/eclipse/build-eclipse.nix
> @@ -53,7 +53,7 @@ stdenv.mkDerivation rec {
>    ''; # */
>  
>    meta = {
> -    homepage = http://www.eclipse.org/;
> +    homepage = https://www.eclipse.org/;

👍
