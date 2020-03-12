From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pytest-html: init at 2.1.0
Date: Thu, 12 Mar 2020 00:55:32 +0000
Message-ID: <82363.rc391349788@nixpkgs.nixlore.dev>
In-Reply-To: <82363.patch.bc1468e28527@nixpkgs.nixlore.dev>
References: <82363@nixpkgs.nixlore.dev> <82363.patch.bc1468e28527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82363#discussion_r391349788
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-metadata/default.nix b/pkgs/development/python-modules/pytest-metadata/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ setuptools_scm ];
> +  propagatedBuildInputs = [ pytest ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Plugin for accessing test session metadata";
> +    homepage = https://github.com/pytest-dev/pytest-metadata;

```suggestion
    homepage = "https://github.com/pytest-dev/pytest-metadata";
```
