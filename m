From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/slim: reintroduce
Date: Mon, 10 Feb 2020 19:49:02 +0000
Message-ID: <75389.rc377279522@nixpkgs.nixlore.dev>
In-Reply-To: <75389.patch.debc8b234b47@nixpkgs.nixlore.dev>
References: <75389@nixpkgs.nixlore.dev> <75389.patch.debc8b234b47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75389#discussion_r377279522
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/slim.nix b/nixos/tests/slim.nix
> @@ -0,0 +1,66 @@
> +import ./make-test.nix ({ pkgs, ...} : {
> +  name = "slim";
> +
> +  meta = with pkgs.stdenv.lib.maintainers; {
> +    maintainers = [ aszlig ];

@oxij
