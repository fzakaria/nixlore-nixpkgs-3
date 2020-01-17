From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.dash: init at 1.8.0
Date: Fri, 17 Jan 2020 20:05:38 +0000
Message-ID: <77837.rc368114465@nixpkgs.nixlore.dev>
In-Reply-To: <77837.patch.fdb2d97288f5@nixpkgs.nixlore.dev>
References: <77837@nixpkgs.nixlore.dev> <77837.patch.fdb2d97288f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77837#discussion_r368114465
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dash/default.nix b/pkgs/development/python-modules/dash/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    dash-html-components
> +    dash-table
> +  ];
> +
> +  # No tests in archive
> +  doCheck = false;
> +
> +  meta = {

also useful for referencing maintainers
```suggestion
  meta = with lib; {
```
