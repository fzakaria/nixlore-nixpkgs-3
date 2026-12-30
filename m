From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flash-attn-4: 4.0.0.beta45 -> 4.0.0.beta46
Date: Wed, 30 Dec 2026 09:54:51 +0000
Message-ID: <609361.rc5096615528@nixpkgs.nixlore.dev>
In-Reply-To: <609361.rc5096536781@nixpkgs.nixlore.dev>
References: <609361@nixpkgs.nixlore.dev> <609361.rc5096536781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609361#discussion_r5096615528
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flash-attn-4/default.nix b/pkgs/development/python-modules/flash-attn-4/default.nix
> @@ -21,7 +21,7 @@
>  }:
>  buildPythonPackage (finalAttrs: {
>    pname = "flash-attn-4";
> -  version = "4.0.0.beta45";
> +  version = "4.0.0.beta46";

right, it points to same commit ? whats the point of release then ?
