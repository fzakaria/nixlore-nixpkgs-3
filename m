From: "DerDennisOP" <DerDennisOP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] htb-toolkit: init at 1.0.0
Date: Mon, 14 Dec 2026 16:56:00 +0000
Message-ID: <571504.rc4916766866@nixpkgs.nixlore.dev>
In-Reply-To: <571504.patch.a9ab6ed67204@nixpkgs.nixlore.dev>
References: <571504@nixpkgs.nixlore.dev> <571504.patch.a9ab6ed67204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571504#discussion_r4916766866
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ht/htb-toolkit/package.nix b/pkgs/by-name/ht/htb-toolkit/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "htb-toolkit";
> +  version = "1.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "Athena-OS";
> +    repo = "htb-toolkit";
> +    # https://github.com/D3vil0p3r/htb-toolkit/issues/3

```suggestion
```
