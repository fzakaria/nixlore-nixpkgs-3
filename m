From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Introducing NetBSD userland
Date: Tue, 17 Apr 2018 15:24:38 +0000
Message-ID: <38822.rc182114407@nixpkgs.nixlore.dev>
In-Reply-To: <38822.patch.31ef995e37ad@nixpkgs.nixlore.dev>
References: <38822@nixpkgs.nixlore.dev> <38822.patch.31ef995e37ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38822#discussion_r182114407
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/netbsd/default.nix b/pkgs/os-specific/bsd/netbsd/default.nix
> @@ -0,0 +1,368 @@
> [...]
> +    SHLINKDIR="/usr/libexec";
> +    SHLIBDIR="/usr/lib";
> +
> +    # not using bsd binutils
> +    OBJCOPY = "echo fake objcopy";
> +
> +    # these values should be correct
> +    # logic needs to change for cross compile

It does? This seems correct to me :).
