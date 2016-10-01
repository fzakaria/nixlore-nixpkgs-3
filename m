From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Bin bash cleanup
Date: Sat, 01 Oct 2016 11:46:45 +0000
Message-ID: <19125.rc81448843@nixpkgs.nixlore.dev>
In-Reply-To: <19125.rc81448656@nixpkgs.nixlore.dev>
References: <19125@nixpkgs.nixlore.dev> <19125.rc81448656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19125#discussion_r81448843
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/bash/default.nix b/pkgs/shells/bash/default.nix
> @@ -113,6 +113,6 @@ stdenv.mkDerivation rec {
>    };
>  
>    passthru = {
> -    shellPath = "/bin/bash";
> +    shellPath = "${bash}/bin/bash";

https://github.com/NixOS/nixpkgs/blob/master/doc/stdenv.xml#L255-L280
