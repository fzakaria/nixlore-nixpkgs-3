From: "ndowens" <ndowens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] instead-launcher: init at 0.6.3
Date: Sat, 01 Apr 2017 01:58:35 +0000
Message-ID: <24521.rc109274426@nixpkgs.nixlore.dev>
In-Reply-To: <24521.patch.57a29cab6a39@nixpkgs.nixlore.dev>
References: <24521@nixpkgs.nixlore.dev> <24521.patch.57a29cab6a39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24521#discussion_r109274426
X-GitHub-Login: ndowens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/instead-launcher/default.nix b/pkgs/games/instead-launcher/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  buildInputs = [ zlib ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://instead.syscall.ru/wiki/en/instead-launcher;
> +    description = "Install and play games from INSTEAD repository";
> +    license = licenses.gpl2;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ orivej ];

use [ maintainers.orivej ]; for single maintainer instead of "plural" with maintainers;
