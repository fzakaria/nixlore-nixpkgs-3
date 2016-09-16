From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkcs11-helper: git rev -> 1.11, openvpn w/ pkcs11-helper support
Date: Fri, 16 Sep 2016 13:34:15 +0000
Message-ID: <18650.rc79169550@nixpkgs.nixlore.dev>
In-Reply-To: <18650.patch.ed02a770aef8@nixpkgs.nixlore.dev>
References: <18650@nixpkgs.nixlore.dev> <18650.patch.ed02a770aef8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18650#discussion_r79169550
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pkcs11helper/default.nix b/pkgs/development/libraries/pkcs11helper/default.nix
> @@ -1,22 +1,21 @@
> [...]
>    };
>  
>    buildInputs = [ pkgconfig openssl autoreconfHook ];
>  
>    meta = with stdenv.lib; {
>      homepage = https://www.opensc-project.org/opensc/wiki/pkcs11-helper;
> -    license = with licenses; [ "BSD" gpl2 ];
> +    license = with licenses; [ bsd gpl2 ];

Should be `bsd3`
