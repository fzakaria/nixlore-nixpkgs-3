From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] django-maintenance-mode: init at 0.13.1
Date: Fri, 12 Jul 2019 07:52:26 +0000
Message-ID: <64520.rc302866170@nixpkgs.nixlore.dev>
In-Reply-To: <64520.patch.91364bd28b25@nixpkgs.nixlore.dev>
References: <64520@nixpkgs.nixlore.dev> <64520.patch.91364bd28b25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64520#discussion_r302866170
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-maintenance-mode/default.nix b/pkgs/development/python-modules/django-maintenance-mode/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "fabiocaccamo";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "06li0rbfc8f68y472dvp95sb5c9s5b15a4zjb2xdi5a7fndra4lr";
> +  };
> +
> +  buildInputs = [ pytest ];

`checkInputs`
