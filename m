From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackage.markdownsuperscript: init at 2.0.0
Date: Sat, 01 Jul 2017 17:18:17 +0000
Message-ID: <26985.rc125165651@nixpkgs.nixlore.dev>
In-Reply-To: <26985.rc125078009@nixpkgs.nixlore.dev>
References: <26985@nixpkgs.nixlore.dev> <26985.rc125078009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26985#discussion_r125165651
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/markdownsuperscript/default.nix b/pkgs/development/python-modules/markdownsuperscript/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1dsx21h9hkx098d5azpw81dcz23rrgzrwlymwv7jri348q26p748";
> +  };
> +
> +  propagatedBuildInputs = [ markdown ];
> +
> +  doCheck = false; # Tests depend on packages which are not available yet in nixpkgs

@Zimmi48 
```
# Missing test dependencies, see https://github.com/NixOS/nixpkgs/pull/26985
```
