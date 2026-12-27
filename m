From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] entangled: 2.4.3 -> 2.10.0 + updated dependencies
Date: Sun, 27 Dec 2026 12:10:34 +0000
Message-ID: <605776.rc5066180947@nixpkgs.nixlore.dev>
In-Reply-To: <605776.rc5061321445@nixpkgs.nixlore.dev>
References: <605776@nixpkgs.nixlore.dev> <605776.rc5061321445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605776#discussion_r5066180947
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/entangled/package.nix b/pkgs/by-name/en/entangled/package.nix
> @@ -7,14 +7,14 @@
>  
>  python3Packages.buildPythonApplication (finalAttrs: {
>    pname = "entangled";

Does the package itself need to become entangled-cli + entangled alias?
