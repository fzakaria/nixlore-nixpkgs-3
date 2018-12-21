From: "goertzenator" <goertzenator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add generic x86_32 support
Date: Fri, 21 Dec 2018 18:10:44 +0000
Message-ID: <52634.rc243654003@nixpkgs.nixlore.dev>
In-Reply-To: <52634.rc243647214@nixpkgs.nixlore.dev>
References: <52634@nixpkgs.nixlore.dev> <52634.rc243647214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52634#discussion_r243654003
X-GitHub-Login: goertzenator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/doubles.nix b/lib/systems/doubles.nix
> @@ -12,11 +12,14 @@ let
>      "mipsel-linux"
>  
>      "i686-cygwin" "i686-freebsd" "i686-linux" "i686-netbsd" "i686-openbsd"
> +    "i586-cygwin" "i586-freebsd" "i586-linux" "i586-netbsd" "i586-openbsd"
> +    "i486-cygwin" "i486-freebsd" "i486-linux" "i486-netbsd" "i486-openbsd"
> +    "i386-cygwin" "i386-freebsd" "i386-linux" "i386-netbsd" "i386-openbsd"

Should I purge all i386 support from the PR or just this i386 line?
