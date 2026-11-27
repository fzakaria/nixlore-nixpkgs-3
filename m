From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] lean4: bundle external kernels
Date: Fri, 27 Nov 2026 14:44:08 +0000
Message-ID: <591796.rc4720722709@nixpkgs.nixlore.dev>
In-Reply-To: <591796.patch.29bde4562e74@nixpkgs.nixlore.dev>
References: <591796@nixpkgs.nixlore.dev> <591796.patch.29bde4562e74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591796#discussion_r4720722709
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261127144408.03L3b_O4WlVRpH4XcN1QYjG53s-rT3EdMFJkfwrhsxw@z>

> diff --git a/pkgs/by-name/co/con-ron/package.nix b/pkgs/by-name/co/con-ron/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  version = "0-unstable-2026-11-17";
> +
> +  __structuredAttrs = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "leanprover";
> +    repo = "con-ron";
> +    rev = "de06320fcdce1ee999bb7a751725e5840d54c3fe";

```suggestion
    rev = "cb54c9a4e5f604a678b0230f96b8358b9fd73c82";
```
