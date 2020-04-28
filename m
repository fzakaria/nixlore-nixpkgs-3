From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pylibftdi: init at 0.18.1
Date: Tue, 28 Apr 2020 03:04:58 +0000
Message-ID: <71286.rc416292056@nixpkgs.nixlore.dev>
In-Reply-To: <71286.rc410621126@nixpkgs.nixlore.dev>
References: <71286@nixpkgs.nixlore.dev> <71286.rc410621126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71286#discussion_r416292056
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pylibftdi/default.nix b/pkgs/development/python-modules/pylibftdi/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +, libftdi1
> +, libusb1
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pylibftdi";
> +  version = "0.17.0";
> +  disabled = pythonOlder "3"; # compatibility with httpserver

Yes, sure
