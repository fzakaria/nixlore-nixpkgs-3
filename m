From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.rotate-backups: init at 6.0
Date: Wed, 17 Jul 2019 17:35:05 +0000
Message-ID: <64989.rc304556517@nixpkgs.nixlore.dev>
In-Reply-To: <64989.patch.3d91e7fde081@nixpkgs.nixlore.dev>
References: <64989@nixpkgs.nixlore.dev> <64989.patch.3d91e7fde081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64989#discussion_r304556517
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/capturer/default.nix b/pkgs/development/python-modules/capturer/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  propagatedBuildInputs = [ humanfriendly ];
> +
> +  meta = with lib; {
> +    description = "Easily capture stdout/stderr of the current process and subprocesses";
> +    homepage = https://github.com/xolox/python-capturer;
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ eyjhb ];

```suggestion
    maintainers = with maintainers; [ eyjhb ];
```
