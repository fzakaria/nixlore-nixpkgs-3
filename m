From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/17]_flatpak:_1.4.2_=E2=86=92_1.6.1?=
Date: Sat, 08 Feb 2020 15:13:58 +0000
Message-ID: <79416.rc376715391@nixpkgs.nixlore.dev>
In-Reply-To: <79416.patch.26a06b7917aa@nixpkgs.nixlore.dev>
References: <79416@nixpkgs.nixlore.dev> <79416.patch.26a06b7917aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79416#discussion_r376715391
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ostree/default.nix b/pkgs/tools/misc/ostree/default.nix
> @@ -31,26 +31,29 @@
> [...]
> -    # Disable test-gpg-verify-result.test,
> -    # https://github.com/ostreedev/ostree/issues/1634
> -    ./disable-test-gpg-verify-result.patch
> -
>      # Tests access the helper using relative path
>      # https://github.com/ostreedev/ostree/issues/1593
> +    # Patch from https://github.com/ostreedev/ostree/pull/1633
>      ./01-Drop-ostree-trivial-httpd-CLI-move-to-tests-director.patch

we should re PR this patch since we're keeping it in syrc
