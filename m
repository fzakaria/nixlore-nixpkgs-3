From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonnet: Init at 2.3.0
Date: Fri, 09 Feb 2018 01:30:44 +0000
Message-ID: <34647.rc167119235@nixpkgs.nixlore.dev>
In-Reply-To: <34647.patch.1d1209381a04@nixpkgs.nixlore.dev>
References: <34647@nixpkgs.nixlore.dev> <34647.patch.1d1209381a04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34647#discussion_r167119235
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pythonnet/default.nix b/pkgs/development/python-modules/pythonnet/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +    pycparser
> +
> +    pkgconfig
> +    dotnetbuildhelpers
> +    clang
> +
> +    NUnit360
> +    UnmanagedExports127

Shouldn't these two go into `buildInputs`?
