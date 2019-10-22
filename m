From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.confuse: init at 1.0.0
Date: Tue, 22 Oct 2019 21:31:08 +0000
Message-ID: <71263.rc337760129@nixpkgs.nixlore.dev>
In-Reply-To: <71263.patch.53ebe031dcf2@nixpkgs.nixlore.dev>
References: <71263@nixpkgs.nixlore.dev> <71263.patch.53ebe031dcf2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71263#discussion_r337760129
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/confuse/default.nix b/pkgs/development/python-modules/confuse/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    rev = "1619d3ac33d2959cd5f4aa9ad725935b790ad12f";
> +    sha256 = "0my2f97da6d1l9xjg3i493xhngrx3d2n8i0hbb2la6d37i7kj5l2";
> +  };
> +
> +  propagatedBuildInputs = [ pyyaml ];
> +
> +  checkInputs = [
> +    tox

```suggestion
```
