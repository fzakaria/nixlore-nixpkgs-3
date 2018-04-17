From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.django: 1.11.9 -> 1.11.12
Date: Tue, 17 Apr 2018 10:02:55 +0000
Message-ID: <39047.rc182019441@nixpkgs.nixlore.dev>
In-Reply-To: <39047.patch.44b82c6a8efb@nixpkgs.nixlore.dev>
References: <39047@nixpkgs.nixlore.dev> <39047.patch.44b82c6a8efb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39047#discussion_r182019441
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django/1_11.nix b/pkgs/development/python-modules/django/1_11.nix
> @@ -7,13 +7,13 @@
>  buildPythonPackage rec {
>    pname = "Django";
>    name = "${pname}-${version}";

Can you drop that line?
