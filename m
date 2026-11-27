From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] lean4: bundle external kernels
Date: Fri, 27 Nov 2026 14:43:45 +0000
Message-ID: <591796.rc4720718974@nixpkgs.nixlore.dev>
In-Reply-To: <591796.patch.7d1e83e5cf39@nixpkgs.nixlore.dev>
References: <591796@nixpkgs.nixlore.dev> <591796.patch.7d1e83e5cf39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591796#discussion_r4720718974
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261127144345.dNeGdOZMfmpB0oXE1J6gKs5rI6hT0DvyespZPhXuNCk@z>

> diff --git a/pkgs/by-name/co/con-leche/package.nix b/pkgs/by-name/co/con-leche/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +  version = "0-unstable-2026-11-21";
> +
> +  isLibrary = false;
> +
> +  src = fetchFromGitHub {
> +    owner = "leanprover";
> +    repo = "con-leche";
> +    rev = "5ea446d5c79d23ef1f954215d094db2162f1ab6f";

```suggestion
    rev = "b46cb0e6138d975e657857526839a3c7d8a1df20";
```
