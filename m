From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages update: asn1ate and asn2quickder
Date: Tue, 23 Jan 2018 07:02:32 +0000
Message-ID: <34161.rc163157863@nixpkgs.nixlore.dev>
In-Reply-To: <34161.rc163091666@nixpkgs.nixlore.dev>
References: <34161@nixpkgs.nixlore.dev> <34161.rc163091666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34161#discussion_r163157863
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/asn1ate/default.nix b/pkgs/development/python-modules/asn1ate/default.nix
> @@ -3,13 +3,12 @@
>  
>  buildPythonPackage rec {
>    pname = "asn1ate";
> -  date = "20160810";
> -  version = "unstable-${date}";
> +  version= "0.6";
>    name = "${pname}-${version}";

Not for Python. `buildPythonPackage` will automatically derive it from `pname` and `version`.
