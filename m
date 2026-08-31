From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: split desktop app into t3code-desktop and t3code-cli
Date: Mon, 31 Aug 2026 03:38:51 +0000
Message-ID: <555814.rc3891542640@nixpkgs.nixlore.dev>
In-Reply-To: <555814.patch.a96cc52c2bcd@nixpkgs.nixlore.dev>
References: <555814@nixpkgs.nixlore.dev> <555814.patch.a96cc52c2bcd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555814#discussion_r3891542640
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260831033851.BtgZhIXM9BOD2mG-r3CgcC2uyKIrecQsNlOBFdbWOzs@z>

> diff --git a/pkgs/by-name/t3/t3code-desktop/package.nix b/pkgs/by-name/t3/t3code-desktop/package.nix
> @@ -0,0 +1,156 @@
> [...]
> +      "$out"/share/icons/t3code.png
> +    install --mode=444 ${t3code-unwrapped.src}/assets/prod/logo.svg \
> +      "$out"/share/icons/hicolor/scalable/apps/t3code.svg
> +  '';
> +
> +  meta = {
> +    description = "Minimal web GUI for coding agents";
> +    # Manually inherit so that pos works

```suggestion
```
