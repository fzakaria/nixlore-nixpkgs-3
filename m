From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitmath: init at 1.3.1.2
Date: Tue, 10 Apr 2018 11:42:20 +0000
Message-ID: <37462.rc180388292@nixpkgs.nixlore.dev>
In-Reply-To: <37462.patch.10863b0aa35d@nixpkgs.nixlore.dev>
References: <37462@nixpkgs.nixlore.dev> <37462.patch.10863b0aa35d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37462#discussion_r180388292
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/progressbar33/default.nix b/pkgs/development/python-modules/progressbar33/default.nix
> @@ -0,0 +1,18 @@
> [...]
> +  pname = "progressbar33";
> +  version = "2.4";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1zvf6zs5hzrc03p9nfs4p16vhilqikycvv1yk0pxn8s07fdhvzji";
> +  };
> +

```
# no tests implemented
doCheck = false;
```
