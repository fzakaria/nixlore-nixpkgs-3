From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sphinxcontrib-qthelp init at 1.0.2
Date: Mon, 21 Oct 2019 23:22:50 +0000
Message-ID: <71598.rc337282317@nixpkgs.nixlore.dev>
In-Reply-To: <71598.patch.f8713e8cab7c@nixpkgs.nixlore.dev>
References: <71598@nixpkgs.nixlore.dev> <71598.patch.f8713e8cab7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71598#discussion_r337282317
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinxcontrib-qthelp/default.nix b/pkgs/development/python-modules/sphinxcontrib-qthelp/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  version = "1.0.2";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "79465ce11ae5694ff165becda529a600c754f4bc459778778c7017374d4d406f";
> +  };
> +
> +  propagatedBuildInputs = [  ];

```suggestion
```
