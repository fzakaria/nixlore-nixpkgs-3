From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yubikey-agent: 0.1.6 -> 0.2.0
Date: Mon, 21 Dec 2026 10:02:21 +0000
Message-ID: <605248.rc4999544981@nixpkgs.nixlore.dev>
In-Reply-To: <605248.patch.2c02823e38e3@nixpkgs.nixlore.dev>
References: <605248@nixpkgs.nixlore.dev> <605248.patch.2c02823e38e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605248#discussion_r4999544981
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221100221.CaXny_f6fATfo4GqDGiR2OORvKRtxEAATiyTkczUmDk@z>

> diff --git a/pkgs/by-name/yu/yubikey-agent/package.nix b/pkgs/by-name/yu/yubikey-agent/package.nix
> @@ -11,25 +11,23 @@
> [...]
> -  version = "0.1.6";
> +  version = "0.2.0";
>    src = fetchFromGitHub {
>      owner = "FiloSottile";
>      repo = "yubikey-agent";
>      rev = "v${finalAttrs.version}";
> -    sha256 = "sha256-Knk1ipBOzjmjrS2OFUMuxi1TkyDcSYlVKezDWT//ERY=";
> +    sha256 = "sha256-YIIw2pqEoG1jZs9uQfhaXM5Tfj6aXTIrpQ4UrAbY/nY=";

```suggestion
    hash = "sha256-YIIw2pqEoG1jZs9uQfhaXM5Tfj6aXTIrpQ4UrAbY/nY=";
```
