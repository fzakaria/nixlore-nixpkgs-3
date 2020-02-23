From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.stestr: init at 2.6.0
Date: Sun, 23 Feb 2020 18:19:35 +0000
Message-ID: <78879.rc383026690@nixpkgs.nixlore.dev>
In-Reply-To: <78879.patch.d298702cae5e@nixpkgs.nixlore.dev>
References: <78879@nixpkgs.nixlore.dev> <78879.patch.d298702cae5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78879#discussion_r383026690
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/stestr/default.nix b/pkgs/development/python-modules/stestr/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +    pythonSubunit
> +    pyyaml
> +    six
> +    testtools
> +    voluptuous
> +  ];
> +
> +  # remove test requirements that aren't in Nix.

```suggestion
  # remove test requirements that aren't in Nix, see checkPhase.
```
