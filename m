From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.pyfcm: init at 1.4.7
Date: Sun, 25 Aug 2019 12:17:23 +0000
Message-ID: <67321.rc317395547@nixpkgs.nixlore.dev>
In-Reply-To: <67321.rc317343973@nixpkgs.nixlore.dev>
References: <67321@nixpkgs.nixlore.dev> <67321.rc317343973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67321#discussion_r317395547
X-GitHub-Login: mmahut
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

@ldelelis yes, and also helping with issues if they arise. Join us, it's fun.
