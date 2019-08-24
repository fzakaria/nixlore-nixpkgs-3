From: "ldelelis" <ldelelis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.pyfcm: init at 1.4.7
Date: Sat, 24 Aug 2019 15:36:52 +0000
Message-ID: <67321.rc317365410@nixpkgs.nixlore.dev>
In-Reply-To: <67321.rc317343973@nixpkgs.nixlore.dev>
References: <67321@nixpkgs.nixlore.dev> <67321.rc317343973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67321#discussion_r317365410
X-GitHub-Login: ldelelis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyfcm/default.nix b/pkgs/development/python-modules/pyfcm/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  propagatedBuildInputs = [ requests-toolbelt ];
> +
> +  # Pypi does not provide test files
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Python client for FCM - Firebase Cloud Messaging (Android, iOS and Web)";

What would this imply? just being on top of new releases to update the package's version?
