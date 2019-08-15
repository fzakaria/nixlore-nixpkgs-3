From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.easysnmp: init at 0.2.5; python3Packages.poster3: init at 0.8.1
Date: Thu, 15 Aug 2019 16:36:06 +0000
Message-ID: <66645.rc314394996@nixpkgs.nixlore.dev>
In-Reply-To: <66645.patch.1f11ee1a289b@nixpkgs.nixlore.dev>
References: <66645@nixpkgs.nixlore.dev> <66645.patch.1f11ee1a289b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66645#discussion_r314394996
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/poster3/default.nix b/pkgs/development/python-modules/poster3/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  doCheck = true;
> +
> +  meta = {
> +    description = "Streaming HTTP uploads and multipart/form-data encoding";
> +    homepage = https://atlee.ca/software/poster/;
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ WhittlesJr ];

```suggestion
    maintainers = with maintainers; [ WhittlesJr ];
```
