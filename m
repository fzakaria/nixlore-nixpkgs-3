From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Tebreak, minia, last, bx-python, python-lzo
Date: Thu, 19 Dec 2019 06:46:38 +0000
Message-ID: <75900.rc359707722@nixpkgs.nixlore.dev>
In-Reply-To: <75900.patch.cf436a812ad8@nixpkgs.nixlore.dev>
References: <75900@nixpkgs.nixlore.dev> <75900.patch.cf436a812ad8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75900#discussion_r359707722
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-lzo/default.nix b/pkgs/development/python-modules/python-lzo/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  };
> +
> +  buildInputs = [ lzo ];
> +  propagatedBuildInputs = [ ];
> +  checkInputs = [ nose ];
> +
> +  meta = with lib; {
> +    homepage = "https://pypi.org/project/python-lzo/";

pypi is a package repo, I would prefer github
```suggestion
    homepage = "https://github.com/jd-boyd/python-lzo";
```
