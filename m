From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pynwb: init at 1.3.0
Date: Fri, 10 Apr 2020 19:44:30 +0000
Message-ID: <84857.rc406913182@nixpkgs.nixlore.dev>
In-Reply-To: <84857.patch.b3e5029b251f@nixpkgs.nixlore.dev>
References: <84857@nixpkgs.nixlore.dev> <84857.patch.b3e5029b251f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84857#discussion_r406913182
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pynwb/default.nix b/pkgs/development/python-modules/pynwb/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    numpy
> +    pandas
> +    python-dateutil
> +  ];
> +
> +  meta = with lib; {
> +    description = "Package for working with Neurodata stored in the NWB format";
> +    homepage = https://github.com/NeurodataWithoutBorders/pynwb;

rfc 45
```suggestion
    homepage = "https://github.com/NeurodataWithoutBorders/pynwb";
```
