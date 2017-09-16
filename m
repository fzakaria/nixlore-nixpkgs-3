From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tools/system/supervise: init at 1.0.0
Date: Sat, 16 Sep 2017 02:31:09 +0000
Message-ID: <29091.rc139276257@nixpkgs.nixlore.dev>
In-Reply-To: <29091.patch.371a7874bc4b@nixpkgs.nixlore.dev>
References: <29091@nixpkgs.nixlore.dev> <29091.patch.371a7874bc4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29091#discussion_r139276257
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/supervise_api/default.nix b/pkgs/development/python-modules/supervise_api/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  # no tests
> +  doCheck = false;
> +
> +  meta = {
> +    description = "An API for running processes safely and securely";
> +    homepage = https://github.com/catern/supervise;
> +    license = with lib.licenses; [ lgpl3 ];

Why not just `license = lib.licenses.lgpl3;`?
