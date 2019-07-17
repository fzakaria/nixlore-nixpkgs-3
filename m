From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.rotate-backups: init at 6.0
Date: Wed, 17 Jul 2019 17:34:52 +0000
Message-ID: <64989.rc304556407@nixpkgs.nixlore.dev>
In-Reply-To: <64989.patch.1de0c3275a96@nixpkgs.nixlore.dev>
References: <64989@nixpkgs.nixlore.dev> <64989.patch.1de0c3275a96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64989#discussion_r304556407
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/coloredlogs/default.nix b/pkgs/development/python-modules/coloredlogs/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  propagatedBuildInputs = [ humanfriendly verboselogs pytest pytestcov capturer ];
> +
> +  meta = with lib; {
> +    description = "Colored stream handler for Python's logging module";
> +    homepage = https://github.com/xolox/python-coloredlogs;
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ eyjhb ];

```suggestion
    maintainers = with maintainers; [ eyjhb ];
```
