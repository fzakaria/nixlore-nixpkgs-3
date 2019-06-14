From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.infix: init at 1.2
Date: Fri, 14 Jun 2019 00:30:09 +0000
Message-ID: <63075.rc293624431@nixpkgs.nixlore.dev>
In-Reply-To: <63075.patch.2d4c71b902f2@nixpkgs.nixlore.dev>
References: <63075@nixpkgs.nixlore.dev> <63075.patch.2d4c71b902f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63075#discussion_r293624431
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/infix/default.nix b/pkgs/development/python-modules/infix/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  version = "1.2";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "a1bfdcf875bc072f41e426d0673f2e3017750743bb90cc725fffb292eb09648c";
> +  };
> +
> +  doCheck = true;

```suggestion
  # No Tests
  doCheck = false;
```

I don't see any tests.
