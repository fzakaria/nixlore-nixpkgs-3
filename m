From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Update vdirsyncer
Date: Tue, 09 Jan 2018 11:53:57 +0000
Message-ID: <33052.rc160386864@nixpkgs.nixlore.dev>
In-Reply-To: <33052.patch.c94265c4edcf@nixpkgs.nixlore.dev>
References: <33052@nixpkgs.nixlore.dev> <33052.patch.c94265c4edcf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33052#discussion_r160386864
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/milksnake/default.nix b/pkgs/development/python-modules/milksnake/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  propagatedBuildInputs = [
> +   cffi
> +  ];
> +
> +  meta = with lib; {
> +    description = "A python library that extends setuptools for binary extensions.";
> +    homepage = https://pypi.python.org/pypi/milksnake/;
> +    license = licenses.apl;

maintainer?
