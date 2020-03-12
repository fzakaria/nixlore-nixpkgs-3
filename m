From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pytest-html: init at 2.1.0
Date: Thu, 12 Mar 2020 00:54:56 +0000
Message-ID: <82363.rc391349628@nixpkgs.nixlore.dev>
In-Reply-To: <82363.patch.be8e67c50363@nixpkgs.nixlore.dev>
References: <82363@nixpkgs.nixlore.dev> <82363.patch.be8e67c50363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82363#discussion_r391349628
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-html/default.nix b/pkgs/development/python-modules/pytest-html/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    inherit pname version;
> +    sha256 = "14cy5iixi6i8i5r5xvvkhwk48zgxnb1ypbp0g1343mwfdihshic6";
> +  };
> +
> +  nativeBuildInputs = [ setuptools_scm ];
> +  propagatedBuildInputs = [ pytest pytest-metadata ];
> +
> +  disabled = pythonOlder "3.6";

move up please
```suggestion
```
