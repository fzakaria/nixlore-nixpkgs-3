From: "disassembler" <disassembler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.pyfcm: init at 1.4.7
Date: Sat, 24 Aug 2019 04:10:11 +0000
Message-ID: <67321.rc317343973@nixpkgs.nixlore.dev>
In-Reply-To: <67321.patch.5d770e95efa4@nixpkgs.nixlore.dev>
References: <67321@nixpkgs.nixlore.dev> <67321.patch.5d770e95efa4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67321#discussion_r317343973
X-GitHub-Login: disassembler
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

would you be willing to add yourself as a maintainer?
