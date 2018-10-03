From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update macOS frameworks to 10.12
Date: Wed, 03 Oct 2018 19:08:15 +0000
Message-ID: <47678.rc222431797@nixpkgs.nixlore.dev>
In-Reply-To: <47678.rc222088088@nixpkgs.nixlore.dev>
References: <47678@nixpkgs.nixlore.dev> <47678.rc222088088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47678#discussion_r222431797
X-GitHub-Login: veprbl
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

@matthewbauer Not that I know of. In the end of the day you just get a list and the rest of the machinery stays the same. You are not able to easily edit it, but its content have a clear motivation. And you also recover some missing symbols that used to be skipped in manually maintained list.
