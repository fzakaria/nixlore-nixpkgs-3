From: "KaiHa" <KaiHa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nitrokey-app: 0.5.1 -> 0.6.3
Date: Thu, 23 Mar 2017 20:41:42 +0000
Message-ID: <24219.rc107778279@nixpkgs.nixlore.dev>
In-Reply-To: <24219.rc107539246@nixpkgs.nixlore.dev>
References: <24219@nixpkgs.nixlore.dev> <24219.rc107539246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24219#discussion_r107778279
X-GitHub-Login: KaiHa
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

I fixed the issues you mentioned, thanks for pointing out. 

I keep the patches for now. But I will keep in mind your recommendation and will reexamine my decision when updating to the next upstream version.
