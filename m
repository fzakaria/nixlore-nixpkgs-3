From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tockloader: init at v1.4.0
Date: Sun, 03 May 2020 19:30:38 +0000
Message-ID: <80829.rc419148403@nixpkgs.nixlore.dev>
In-Reply-To: <80829.rc419147982@nixpkgs.nixlore.dev>
References: <80829@nixpkgs.nixlore.dev> <80829.rc419147982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80829#discussion_r419148403
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tockloader/default.nix b/pkgs/development/python-modules/tockloader/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [
> +    "tockloader"
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/tock/tockloader;

Done
