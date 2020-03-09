From: "bignaux" <bignaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] appimage-run: unify appimageTools and appimage-run
Date: Mon, 09 Mar 2020 11:47:33 +0000
Message-ID: <81833.rc389610675@nixpkgs.nixlore.dev>
In-Reply-To: <81833.rc389596537@nixpkgs.nixlore.dev>
References: <81833@nixpkgs.nixlore.dev> <81833.rc389596537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81833#discussion_r389610675
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/appimage/appimage-exec.sh b/pkgs/build-support/appimage/appimage-exec.sh
> @@ -0,0 +1,142 @@
> +#!@shell@

i think it's better to set in nixpkgs with the prefix, then it has no prefix when we use it through the wrapper.
