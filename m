From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doh-proxy: init at 0.0.8
Date: Sat, 27 Oct 2018 13:00:33 +0000
Message-ID: <49158.rc228712239@nixpkgs.nixlore.dev>
In-Reply-To: <49158.patch.a586c14cc436@nixpkgs.nixlore.dev>
References: <49158@nixpkgs.nixlore.dev> <49158.patch.a586c14cc436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49158#discussion_r228712239
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/priority/default.nix b/pkgs/development/python-modules/priority/default.nix
> @@ -0,0 +1,18 @@
> [...]
> +    inherit pname version;
> +    sha256 = "1gpzn9k9zgks0iw5wdmad9b4dry8haiz2sbp6gycpjkzdld9dhbb";
> +  };
> +
> +  meta = with lib; {
> +    homepage = https://python-hyper.org/priority/;
> +    description = "A pure-Python implementation of the HTTP/2 priority tree";
> +    license = [ licenses.mit ];

```suggestion
    license = licenses.mit;
```
