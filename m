From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vim plugins: fix for multiple clang outputs, use clang 6.0
Date: Sun, 23 Sep 2018 13:57:52 +0000
Message-ID: <47171.rc219699891@nixpkgs.nixlore.dev>
In-Reply-To: <47171.rc219699757@nixpkgs.nixlore.dev>
References: <47171@nixpkgs.nixlore.dev> <47171.rc219699757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47171#discussion_r219699891
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/vim2nix/additional-nix-code/clang_complete b/pkgs/misc/vim-plugins/vim2nix/additional-nix-code/clang_complete
> @@ -7,5 +7,8 @@
>      # $ eval echo $(nix-instantiate --eval --expr 'with (import <nixpkgs>) {}; clang.default_cxx_stdlib_compile')
>      preFixup = ''
>        substituteInPlace "$out"/share/vim-plugins/clang_complete/plugin/clang_complete.vim \

Will be removed here: https://github.com/NixOS/nixpkgs/pull/47221/files
