From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python-i3ipc: init at 1.3.0
Date: Sat, 25 Nov 2017 16:18:01 +0000
Message-ID: <32030.rc153049090@nixpkgs.nixlore.dev>
In-Reply-To: <32030.patch.cf2c587ddb4b@nixpkgs.nixlore.dev>
References: <32030@nixpkgs.nixlore.dev> <32030.patch.cf2c587ddb4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32030#discussion_r153049090
X-GitHub-Login: FRidh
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

are you going to maintain this expression?
