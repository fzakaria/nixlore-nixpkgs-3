From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: More intelligent sierra hack
Date: Fri, 08 Sep 2017 00:46:54 +0000
Message-ID: <29096.rc137688716@nixpkgs.nixlore.dev>
In-Reply-To: <29096.rc137682149@nixpkgs.nixlore.dev>
References: <29096@nixpkgs.nixlore.dev> <29096.rc137682149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29096#discussion_r137688716
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/macos-sierra-reexport-hack.bash b/pkgs/build-support/cc-wrapper/macos-sierra-reexport-hack.bash
> @@ -2,67 +2,113 @@
>  
>  set -eu -o pipefail
>  
> +# For cmd | while; read; do ...; done

I'm asking about the comment :)
