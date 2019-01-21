From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sourcehut: init
Date: Mon, 21 Jan 2019 15:26:11 +0000
Message-ID: <54425.rc249490597@nixpkgs.nixlore.dev>
In-Reply-To: <54425.patch.b45ecd0f7072@nixpkgs.nixlore.dev>
References: <54425@nixpkgs.nixlore.dev> <54425.patch.b45ecd0f7072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54425#discussion_r249490597
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiosmtpd/default.nix b/pkgs/development/python-modules/aiosmtpd/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    sha256 = "1xdfk741pjmz1cm8dsi4n5vq4517i175rm94696m3f7kcgk7xsmp";
> +  };
> +
> +  propagatedBuildInputs = [
> +    atpublic
> +  ];
> +
> +  # error: [Errno 111] Connection refused

```suggestion
  # Tests need network access
```
or something along the lines
