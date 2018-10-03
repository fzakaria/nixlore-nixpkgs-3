From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update macOS frameworks to 10.12
Date: Wed, 03 Oct 2018 19:04:45 +0000
Message-ID: <47678.rc222430710@nixpkgs.nixlore.dev>
In-Reply-To: <47678.rc222088088@nixpkgs.nixlore.dev>
References: <47678@nixpkgs.nixlore.dev> <47678.rc222088088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47678#discussion_r222430710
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

@veprbl Were there any issues with this method? Might be worth putting in this PR.
