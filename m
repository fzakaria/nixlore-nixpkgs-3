From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sahel-fonts: init at v1.0.0-alpha22
Date: Sat, 30 Mar 2019 01:15:08 +0000
Message-ID: <58480.rc270607413@nixpkgs.nixlore.dev>
In-Reply-To: <58480.patch.076ed508afe1@nixpkgs.nixlore.dev>
References: <58480@nixpkgs.nixlore.dev> <58480.patch.076ed508afe1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58480#discussion_r270607413
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/sahel-fonts/default.nix b/pkgs/data/fonts/sahel-fonts/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  name = "sahel-fonts";
> +  version = "1.0.0-alpha22";
> +
> +  src = fetchFromGitHub {
> +    owner = "rastikerdar";
> +    repo = "sahel-font";

Use `pname` for the `repo`.
