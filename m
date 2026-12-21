From: "sheeeng" <sheeeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evcxr: added Maintainer, __structuredAttrs, strictDeps,functional jupyter-kernel
Date: Mon, 21 Dec 2026 19:20:46 +0000
Message-ID: <432632.rc5006608309@nixpkgs.nixlore.dev>
In-Reply-To: <432632.patch.4f4d4255cf96@nixpkgs.nixlore.dev>
References: <432632@nixpkgs.nixlore.dev> <432632.patch.4f4d4255cf96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432632#discussion_r5006608309
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221192046.cn0OJRrxrEvtwrI-gAyuKJtcxL1VhHKWdK0qCfG0RHU@z>

> diff --git a/pkgs/by-name/ev/evcxr/package.nix b/pkgs/by-name/ev/evcxr/package.nix

```suggestion
    tag = "v${finalAttrs.version}";
    hash = "sha256-46ViRBLN+dkrMwxvKKfyW03e/DcFz3chyY/Qng2go+A=";
```

Use `tag` and `hash` for clearer intent and adopt current conventions.
