From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update macOS frameworks to 10.12
Date: Sat, 06 Oct 2018 18:50:01 +0000
Message-ID: <47678.rc223190662@nixpkgs.nixlore.dev>
In-Reply-To: <47678.rc222088088@nixpkgs.nixlore.dev>
References: <47678@nixpkgs.nixlore.dev> <47678.rc222088088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47678#discussion_r223190662
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/Libsystem/system_kernel_symbols b/pkgs/os-specific/darwin/apple-source-releases/Libsystem/system_kernel_symbols
> @@ -790,6 +790,8 @@ _removexattr
>  _rename
>  _rename_ext
>  _renameat
> +_renamex_np
> +_renameatx_np

Ok I just cherry-picked these and am doing a mass rebuild. We'll see how it works...
