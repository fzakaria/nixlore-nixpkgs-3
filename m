From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.dash: init at 1.8.0
Date: Fri, 17 Jan 2020 20:04:44 +0000
Message-ID: <77837.rc368114164@nixpkgs.nixlore.dev>
In-Reply-To: <77837.patch.fdb2d97288f5@nixpkgs.nixlore.dev>
References: <77837@nixpkgs.nixlore.dev> <77837.patch.fdb2d97288f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77837#discussion_r368114164
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dash/default.nix b/pkgs/development/python-modules/dash/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    dash-table
> +  ];
> +
> +  # No tests in archive
> +  doCheck = false;
> +
> +  meta = {
> +    description = "Dash is a Python framework for building analytical web applications. No JavaScript required.";

don't need to define the subject, we know it's the description of a given package. "No JavaScript required." is just click-baity
```suggestion
    description = "Python framework for building analytical web applications";
```
