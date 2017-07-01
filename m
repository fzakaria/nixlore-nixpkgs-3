From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] rust uplift for 17.03
Date: Sat, 01 Jul 2017 00:20:50 +0000
Message-ID: <26970.rc125149481@nixpkgs.nixlore.dev>
In-Reply-To: <26970.patch.407a89b79672@nixpkgs.nixlore.dev>
References: <26970@nixpkgs.nixlore.dev> <26970.patch.407a89b79672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26970#discussion_r125149481
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/print-hashes.sh b/pkgs/development/compilers/rust/print-hashes.sh
> @@ -12,6 +25,6 @@ fi
>  
>  for PLATFORM in $PLATFORMS
>  do
> -    URL="$BASEURL/rust-$VERSION-$PLATFORM.tar.gz.sha256"
> +    URL="$BASEURL/$DATE/rust-$VERSION-$PLATFORM.tar.gz.sha256"

You should remove the quotes here and add them on the next line.
