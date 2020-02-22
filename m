From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.scan-build: init at 2.0.18
Date: Sat, 22 Feb 2020 22:20:58 +0000
Message-ID: <80374.rc382946017@nixpkgs.nixlore.dev>
In-Reply-To: <80374.rc381793690@nixpkgs.nixlore.dev>
References: <80374@nixpkgs.nixlore.dev> <80374.rc381793690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80374#discussion_r382946017
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scan-build/default.nix b/pkgs/development/python-modules/scan-build/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    owner = "rizsotto";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "1fpmpg41314qwy6prwknh0hkclcqc1lm7lbmh4r8scsfzs3zch6b";
> +  };
> +
> +  checkInputs = [ nose ];
> +  checkPhase = "nosetests tests/unit";

Alrighty, I've done the equivalent, tests are now passing.
