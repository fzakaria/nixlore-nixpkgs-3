From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.codecov: init at 2.0.9
Date: Sat, 01 Jul 2017 17:02:10 +0000
Message-ID: <27018.rc125165432@nixpkgs.nixlore.dev>
In-Reply-To: <27018.rc125165292@nixpkgs.nixlore.dev>
References: <27018@nixpkgs.nixlore.dev> <27018.rc125165292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27018#discussion_r125165432
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/codecov/default.nix b/pkgs/development/python-modules/codecov/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    sha256 = "037h4dcl8xshlq3rj8409p11rpgnyqrhlhfq8j34s94nm0n1h76v";
> +  };
> +
> +  buildInputs = [ unittest2 ]; # Tests only
> +
> +  propagatedBuildInputs = [ requests coverage ];
> +
> +  patchPhase = ''

OK I'll change this.
