From: "ndowens" <ndowens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nitrokey-app: 0.5.1 -> 0.6.3
Date: Wed, 22 Mar 2017 21:38:11 +0000
Message-ID: <24219.rc107539810@nixpkgs.nixlore.dev>
In-Reply-To: <24219.rc107539246@nixpkgs.nixlore.dev>
References: <24219@nixpkgs.nixlore.dev> <24219.rc107539246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24219#discussion_r107539810
X-GitHub-Login: ndowens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/nitrokey-app/default.nix b/pkgs/tools/security/nitrokey-app/default.nix
> @@ -2,13 +2,13 @@
> [...]
>      owner = "Nitrokey";
>      repo = "nitrokey-app";
>      rev = "v${version}";
> -    sha256 = "0acb2502r3wa0mry6h8sz1k16zaa4bgnhxwxqd1vd1y42xc6g9bw";
> +    sha256 = "1l5l4lwxmyd3jrafw19g12sfc42nd43sv7h7i4krqxnkk6gfx11q";
>    };
>  
>    buildInputs = [

Also, just curious, wouldn't it be some what simpler instead of using a patch to use substituteInPlace since there isn't that many changes?
