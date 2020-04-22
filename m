From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.cloudflare: init at 2.6.5
Date: Wed, 22 Apr 2020 18:09:26 +0000
Message-ID: <85773.rc413205607@nixpkgs.nixlore.dev>
In-Reply-To: <85773.patch.573b8883ad56@nixpkgs.nixlore.dev>
References: <85773@nixpkgs.nixlore.dev> <85773.patch.573b8883ad56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85773#discussion_r413205607
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cloudflare/default.nix b/pkgs/development/python-modules/cloudflare/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  ];
> +
> +  # no tests associated with package
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Python wrapper for the Cloudflare v4 API";
> +    homepage = https://github.com/cloudflare/python-cloudflare;

rfc 45
```suggestion
    homepage = "https://github.com/cloudflare/python-cloudflare";
```
