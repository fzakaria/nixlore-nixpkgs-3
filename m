From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.azure-keyvault: init at 1.1.0
Date: Thu, 31 Jan 2019 09:07:44 +0000
Message-ID: <54976.rc252583425@nixpkgs.nixlore.dev>
In-Reply-To: <54976.patch.376b7fd8141a@nixpkgs.nixlore.dev>
References: <54976@nixpkgs.nixlore.dev> <54976.patch.376b7fd8141a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54976#discussion_r252583425
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/msrest/default.nix b/pkgs/development/python-modules/msrest/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0rnj79fw571hqwj5z8zsraw3aq9lbh0rbc1zykcjrmcqxi5xbbax";
> +  };
> +
> +  propagatedBuildInputs = [ isodate requests requests_oauthlib ];
> +
> +  doCheck = false;

Why?
