From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] google-cloud-speech: init at 0.30.0
Date: Wed, 20 Dec 2017 12:54:58 +0000
Message-ID: <32890.rc158015490@nixpkgs.nixlore.dev>
In-Reply-To: <32890.patch.388c119d0bd2@nixpkgs.nixlore.dev>
References: <32890@nixpkgs.nixlore.dev> <32890.patch.388c119d0bd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32890#discussion_r158015490
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/google_auth/default.nix b/pkgs/development/python-modules/google_auth/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  checkPhase = ''
> +    py.test
> +  '';
> +
> +  meta = {
> +    description = "This library simplifies using Google’s various server-to-server authentication mechanisms to access Google APIs.";
> +    license = "apache";

use `lib.licenses`
