From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tools/system/supervise: init at 1.0.0
Date: Tue, 12 Sep 2017 07:40:22 +0000
Message-ID: <29091.rc138272681@nixpkgs.nixlore.dev>
In-Reply-To: <29091.patch.371a7874bc4b@nixpkgs.nixlore.dev>
References: <29091@nixpkgs.nixlore.dev> <29091.patch.371a7874bc4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29091#discussion_r138272681
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/supervise_api/default.nix b/pkgs/development/python-modules/supervise_api/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  # no tests
> +  doCheck = false;
> +
> +  meta = {
> +    description = "An API for running processes safely and securely";
> +    homepage = https://github.com/catern/supervise;
> +    license = with lib.licenses; [ lgpl3 ];

Do you want to maintain this package?
