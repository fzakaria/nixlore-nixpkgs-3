From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildbot: 0.9.7 -> 0.9.9.post2
Date: Tue, 04 Jul 2017 07:10:42 +0000
Message-ID: <27094.rc125402368@nixpkgs.nixlore.dev>
In-Reply-To: <27094.r47786833@nixpkgs.nixlore.dev>
References: <27094@nixpkgs.nixlore.dev> <27094.r47786833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27094#discussion_r125402368
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pympler/default.nix b/pkgs/development/python-modules/pympler/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    substituteInPlace ./test/asizeof/test_asizeof.py --replace "n, e = test_flatsize" "#n, e = test_flatsize"
> +    substituteInPlace ./test/asizeof/test_asizeof.py --replace "self.assert_(n," "#self.assert_(n,"
> +    substituteInPlace ./test/asizeof/test_asizeof.py --replace "self.assert_(not e" "#self.assert_(not e"
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = http://pythonhosted.org/Pympler/;
> +    description = "A development tool to measure, monitor and analyze the memory behavior of Python objects.";

no dot at the end
