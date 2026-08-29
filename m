From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Autorecon: init at 0-unstable-2025-11-16
Date: Sat, 29 Aug 2026 15:39:32 +0000
Message-ID: <525356.rc3886974093@nixpkgs.nixlore.dev>
In-Reply-To: <525356.patch.561a3f3c211d@nixpkgs.nixlore.dev>
References: <525356@nixpkgs.nixlore.dev> <525356.patch.561a3f3c211d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525356#discussion_r3886974093
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260829153932.RxBrJhucTpfRc0Wu2NSwdMWqCYZX3agjfZxjGwNwtAE@z>

> diff --git a/pkgs/by-name/au/autorecon/package.nix b/pkgs/by-name/au/autorecon/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +  ];
> +
> +  __structuredAttrs = true; # RFC 140
> +
> +  pythonImportsCheck = [ "autorecon" ];
> +
> +  meta = {
> +    description = "multi-threaded network reconnaissance tool which performs automated enumeration of services";

```suggestion
    description = "Multi-threaded network reconnaissance tool which performs automated enumeration of services";
```
