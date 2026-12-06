From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fido2-manage: 0-unstable-2025-06-06 -> 0.2.3
Date: Sun, 06 Dec 2026 21:44:25 +0000
Message-ID: <598263.rc4819011124@nixpkgs.nixlore.dev>
In-Reply-To: <598263.patch.aef45fe0a19a@nixpkgs.nixlore.dev>
References: <598263@nixpkgs.nixlore.dev> <598263.patch.aef45fe0a19a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598263#discussion_r4819011124
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261206214425.jnUD7iCP8JKgGpoOBR4U2v5Z0eIOkrfyWBjadh_u1bY@z>

> diff --git a/pkgs/by-name/fi/fido2-manage/package.nix b/pkgs/by-name/fi/fido2-manage/package.nix
> @@ -2,137 +2,277 @@
> [...]
> +      check
> +      openssl
> +      pcsclite
> +      zlib
> +    ];
> +
> +    cmakeFlags = [
> +      "-DCMAKE_BUILD_TYPE=Release"

```suggestion
```
the cmake hook does that already
