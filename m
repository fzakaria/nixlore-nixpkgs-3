From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitmath: init at 1.3.1.2
Date: Tue, 10 Apr 2018 11:42:12 +0000
Message-ID: <37462.rc180388259@nixpkgs.nixlore.dev>
In-Reply-To: <37462.patch.8c6d83885327@nixpkgs.nixlore.dev>
References: <37462@nixpkgs.nixlore.dev> <37462.patch.8c6d83885327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37462#discussion_r180388259
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/progressbar231/default.nix b/pkgs/development/python-modules/progressbar231/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +
> +  disabled = isPy3k;
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0j0ifxk87xz3wkyacxaiqygghn27wwz6y5pj9k8j2yq7n33fbdam";
> +  };
> +

```
# no tests implemented
doCheck = false;
```
