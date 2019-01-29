From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Fix firefox sync-server
Date: Tue, 29 Jan 2019 15:51:22 +0000
Message-ID: <54739.rc251892672@nixpkgs.nixlore.dev>
In-Reply-To: <54739.patch.957d0589ad71@nixpkgs.nixlore.dev>
References: <54739@nixpkgs.nixlore.dev> <54739.patch.957d0589ad71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54739#discussion_r251892672
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/syncserver/default.nix b/pkgs/servers/syncserver/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +          inherit version;
> +          sha256 = "1vvymhf6ydc885ygqiqpa39xr9v302i1l6nzirjnczqy9llyqvpj";
> +        };
> +      });
> +    };
> +  };
> +
> +# buildPythonPackage is necessary for syncserver to work with paster scripts

```suggestion
# buildPythonPackage is necessary for syncserver to work with gunicorn
```
