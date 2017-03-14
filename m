From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vulnix: init at 1.2.2
Date: Tue, 14 Mar 2017 07:43:56 +0000
Message-ID: <23863.rc105842758@nixpkgs.nixlore.dev>
In-Reply-To: <23863.patch.70322d8b8706@nixpkgs.nixlore.dev>
References: <23863@nixpkgs.nixlore.dev> <23863.patch.70322d8b8706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23863#discussion_r105842758
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/vulnix/requirements.nix b/pkgs/tools/security/vulnix/requirements.nix
> @@ -0,0 +1,531 @@
> [...]
> +      license = licenses.mit;
> +      description = "the modular source code checker: pep8, pyflakes and co";
> +    };
> +  };
> +
> +
> +
> +  lxml = buildPythonPackage {

what is the reason for using this specific version instead of the one we have in python-packages.nix?
