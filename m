From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] CNVkit: init 0.9.6
Date: Fri, 26 Jul 2019 00:56:18 +0000
Message-ID: <64321.rc307553990@nixpkgs.nixlore.dev>
In-Reply-To: <64321.patch.4bb197f4b26a@nixpkgs.nixlore.dev>
References: <64321@nixpkgs.nixlore.dev> <64321.patch.4bb197f4b26a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64321#discussion_r307553990
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyfaidx/default.nix b/pkgs/development/python-modules/pyfaidx/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    inherit pname version;
> +    sha256 = "1akc8hk8rlw7sv07bv1n2r471acvmxwc57gb69frjpcwggf2phls";
> +  };
> +
> +  propagatedBuildInputs = [ six ];
> +
> +  meta = with lib; {
> +    homepage = "https://pypi.org/project/pyfaidx/";

```suggestion
    homepage = "https://github.com/mdshw5/pyfaidx";
```
