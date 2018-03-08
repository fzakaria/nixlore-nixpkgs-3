From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add pyspark
Date: Thu, 08 Mar 2018 15:35:23 +0000
Message-ID: <36529.rc173194360@nixpkgs.nixlore.dev>
In-Reply-To: <36529.patch.4322f2b8c86c@nixpkgs.nixlore.dev>
References: <36529@nixpkgs.nixlore.dev> <36529.patch.4322f2b8c86c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36529#discussion_r173194360
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py4j/default.nix b/pkgs/development/python-modules/py4j/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [  ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Py4J enables Python programs running in a Python interpreter to dynamically access Java objects in a Java Virtual Machine. Methods are called as if the Java objects resided in the Python interpreter and Java collections can be accessed through standard Python collection methods. Py4J also enables Java programs to call back Python objects.";
> +    homepage = https://www.py4j.org/;
> +    license = licenses.bsd;

maintainer?
