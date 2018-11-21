From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pijul: 0.10.0 -> 0.11.0
Date: Wed, 21 Nov 2018 08:36:08 +0000
Message-ID: <50870.rc235292422@nixpkgs.nixlore.dev>
In-Reply-To: <50870.patch.aad20cf9b35e@nixpkgs.nixlore.dev>
References: <50870@nixpkgs.nixlore.dev> <50870.patch.aad20cf9b35e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50870#discussion_r235292422
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/pijul/default.nix b/pkgs/applications/version-management/pijul/default.nix
> @@ -23,13 +23,13 @@ buildRustPackage rec {
>      $out/bin/pijul generate-completions --zsh > $out/share/zsh/site-functions/_pijul
>      $out/bin/pijul generate-completions --fish > $out/share/fish/vendor_completions.d/pijul.fish
>    '';
> -

Please don’t add unneeded white space.
