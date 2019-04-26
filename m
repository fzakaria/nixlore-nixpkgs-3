From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-bindgen: 0.42.2 -> 0.49.0
Date: Fri, 26 Apr 2019 09:23:48 +0000
Message-ID: <60168.rc278871853@nixpkgs.nixlore.dev>
In-Reply-To: <60168.patch.6361e701174c@nixpkgs.nixlore.dev>
References: <60168@nixpkgs.nixlore.dev> <60168.patch.6361e701174c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60168#discussion_r278871853
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/bindgen/default.nix b/pkgs/development/tools/rust/bindgen/default.nix
> @@ -56,7 +56,7 @@ rustPlatform.buildRustPackage rec {
>        As with most compiler related software, this will only work
>        inside a nix-shell with the required libraries as buildInputs.
>      '';
> -    homepage = https://github.com/rust-lang-nursery/rust-bindgen;
> +    homepage = https://github.com/rust-lang/rust-bindgen;

No comment in the commit message why this was changed?
