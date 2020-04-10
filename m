From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.sane: init at 2.8.2
Date: Fri, 10 Apr 2020 20:10:17 +0000
Message-ID: <84935.rc406922166@nixpkgs.nixlore.dev>
In-Reply-To: <84935.patch.f92888912142@nixpkgs.nixlore.dev>
References: <84935@nixpkgs.nixlore.dev> <84935.patch.f92888912142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84935#discussion_r406922166
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sane/default.nix b/pkgs/development/python-modules/sane/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    pname = "python-sane";
> +    sha256 = "0sri01h9sld6w7vgfhwp29n5w19g6idz01ba2giwnkd99k1y2iqg";
> +  };
> +
> +  buildInputs = [
> +    saneBackends
> +  ];
> +

please add tests:
```
copying build/lib.linux-x86_64-3.7/_sane.cpython-37m-x86_64-linux-gnu.so ->

----------------------------------------------------------------------
Ran 0 tests in 0.000s
```
