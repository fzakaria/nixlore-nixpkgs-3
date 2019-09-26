From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Trojita: PGP decryption support
Date: Thu, 26 Sep 2019 14:44:03 +0000
Message-ID: <67932.rc328655424@nixpkgs.nixlore.dev>
In-Reply-To: <67932.rc326990007@nixpkgs.nixlore.dev>
References: <67932@nixpkgs.nixlore.dev> <67932.rc326990007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67932#discussion_r328655424
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kf5gpgmepp/default.nix b/pkgs/development/libraries/kf5gpgmepp/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  propagatedBuildInputs = [ gpgme ];
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  meta = {
> +    license = with lib.licenses; [ lgpl2 ];
> +    maintainers = with lib.maintainers; [ ehmry ];
> +    platforms = with lib.platforms; linux;

No homepage that I could find.
