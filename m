From: "1pakch" <1pakch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python-i3ipc: init at 1.3.0
Date: Mon, 27 Nov 2017 09:39:33 +0000
Message-ID: <32030.rc153145261@nixpkgs.nixlore.dev>
In-Reply-To: <32030.rc153049090@nixpkgs.nixlore.dev>
References: <32030@nixpkgs.nixlore.dev> <32030.rc153049090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32030#discussion_r153145261
X-GitHub-Login: 1pakch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/i3ipc/default.nix b/pkgs/development/python-modules/i3ipc/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  propagatedBuildInputs = [ enum-compat ];
> +
> +  meta = {
> +    homepage = "https://github.com/acrisci/i3ipc-python";
> +    description = "An improved library to control i3wm";
> +    license = pkgs.lib.licenses.bsd3;
> +  };

Yes. Added myself as maintainer here and in lib/maintainers.nix
