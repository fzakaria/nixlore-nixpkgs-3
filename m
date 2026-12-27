From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] interactive-html-bom: fix build (pythonMetadataCheckPhase)
Date: Sun, 27 Dec 2026 18:31:27 +0000
Message-ID: <608016.rc5067835148@nixpkgs.nixlore.dev>
In-Reply-To: <608016.patch.42798380a84a@nixpkgs.nixlore.dev>
References: <608016@nixpkgs.nixlore.dev> <608016.patch.42798380a84a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608016#discussion_r5067835148
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/interactive-html-bom/package.nix b/pkgs/by-name/in/interactive-html-bom/package.nix
> @@ -7,7 +7,7 @@
>  }:
>  
>  python3Packages.buildPythonApplication (finalAttrs: {
> -  pname = "interactive-html-bom";
> +  pname = "InteractiveHtmlBom";

Excuse me??

```suggestion
  pname = "interactivehtmlbom";
```
https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming

> The pname attribute must not contain uppercase letters.
