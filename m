From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.rotate-backups: init at 6.0
Date: Wed, 17 Jul 2019 17:11:00 +0000
Message-ID: <64989.rc304546517@nixpkgs.nixlore.dev>
In-Reply-To: <64989.patch.b7eb5b6f7904@nixpkgs.nixlore.dev>
References: <64989@nixpkgs.nixlore.dev> <64989.patch.b7eb5b6f7904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64989#discussion_r304546517
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/executor/default.nix b/pkgs/development/python-modules/executor/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  # checkInputs = [ virtualenv ];
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Programmer friendly subprocess wrapper";
> +    homepage = https://github.com/xolox/python-executor;
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ eyjhb ];

```suggestion
    maintainers = with maintainers; [ eyjhb ];
```
