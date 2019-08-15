From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.easysnmp: init at 0.2.5; python3Packages.poster3: init at 0.8.1
Date: Thu, 15 Aug 2019 16:38:35 +0000
Message-ID: <66645.rc314395902@nixpkgs.nixlore.dev>
In-Reply-To: <66645.patch.8abfbb93ddd0@nixpkgs.nixlore.dev>
References: <66645@nixpkgs.nixlore.dev> <66645.patch.8abfbb93ddd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66645#discussion_r314395902
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/easysnmp/default.nix b/pkgs/development/python-modules/easysnmp/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +  #  python setup.py test
> +  #'';
> +
> +  meta = {
> +    description = "A blazingly fast and Pythonic SNMP library based on the official Net-SNMP bindings";
> +    homepage = https://easysnmp.readthedocs.io/en/latest/;
> +    license = lib.licenses.bsd3;
> +    maintainers = with lib.maintainers; [ WhittlesJr ];

```suggestion
    maintainers = with maintainers; [ WhittlesJr ];
```
