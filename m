From: "mjm" <mjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] entangled: 2.4.3 -> 2.10.0 + updated dependencies
Date: Sun, 27 Dec 2026 14:46:14 +0000
Message-ID: <605776.rc5066848431@nixpkgs.nixlore.dev>
In-Reply-To: <605776.rc5061321445@nixpkgs.nixlore.dev>
References: <605776@nixpkgs.nixlore.dev> <605776.rc5061321445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605776#discussion_r5066848431
X-GitHub-Login: mjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/entangled/package.nix b/pkgs/by-name/en/entangled/package.nix
> @@ -7,14 +7,14 @@
>  
>  python3Packages.buildPythonApplication (finalAttrs: {
>    pname = "entangled";

It doesn't seem to be required for things to build, so I'd rather it didn't until someone tells me otherwise
