From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] google-cloud-speech: init at 0.30.0
Date: Wed, 20 Dec 2017 12:53:26 +0000
Message-ID: <32890.rc158015208@nixpkgs.nixlore.dev>
In-Reply-To: <32890.patch.16726319325f@nixpkgs.nixlore.dev>
References: <32890@nixpkgs.nixlore.dev> <32890.patch.16726319325f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32890#discussion_r158015208
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/google_api_core/default.nix b/pkgs/development/python-modules/google_api_core/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  checkPhase = ''
> +    py.test
> +  '';
> +
> +  meta = {
> +    description = "This library is not meant to stand-alone. Instead it defines common helpers used by all Google API clients.";
> +    license = "apache";

which specifically? Use `lib.licences`
