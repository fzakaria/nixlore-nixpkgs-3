From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update macOS frameworks to 10.12
Date: Tue, 02 Oct 2018 19:48:08 +0000
Message-ID: <47678.rc222088088@nixpkgs.nixlore.dev>
In-Reply-To: <47678.patch.e6f7f2928f66@nixpkgs.nixlore.dev>
References: <47678@nixpkgs.nixlore.dev> <47678.patch.e6f7f2928f66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47678#discussion_r222088088
X-GitHub-Login: LnL7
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

Are these available on 10.12 and earlier?
