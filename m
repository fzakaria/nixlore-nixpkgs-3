From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aria2-next: init at 3.1.4
Date: Fri, 23 Oct 2026 06:19:28 +0000
Message-ID: <548401.rc4356718673@nixpkgs.nixlore.dev>
In-Reply-To: <548401.patch.b46eb7271229@nixpkgs.nixlore.dev>
References: <548401@nixpkgs.nixlore.dev> <548401.patch.b46eb7271229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548401#discussion_r4356718673
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261023061928.qjuQ3RjNkTMsHiseYTA4YwJlKNQci5qeEcrR32q8JUU@z>

> diff --git a/pkgs/by-name/ar/aria2-next/package.nix b/pkgs/by-name/ar/aria2-next/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +  version = "3.0.8";
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "AnInsomniacy";
> +    repo = "aria2-next";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
