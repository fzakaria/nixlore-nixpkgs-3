From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use https addresses where possible
Date: Sun, 29 Oct 2017 10:17:07 +0000
Message-ID: <30906.rc147576493@nixpkgs.nixlore.dev>
In-Reply-To: <30906.r72692997@nixpkgs.nixlore.dev>
References: <30906@nixpkgs.nixlore.dev> <30906.r72692997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30906#discussion_r147576493
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/eclipse/ecj/default.nix b/pkgs/development/eclipse/ecj/default.nix
> @@ -51,7 +51,7 @@ stdenv.mkDerivation rec {
>  
>      homepage = http://www.eclipse.org/jdt/core/index.php;
>  
> -    # http://www.eclipse.org/legal/epl-v10.html (free software, copyleft)
> +    # https://www.eclipse.org/legal/epl-v10.html (free software, copyleft)

👍
