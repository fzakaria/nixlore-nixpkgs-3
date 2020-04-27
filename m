From: "lblasc" <lblasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luajit_2_0, luajit_2_1: bump to 2020-03-20, GC64 mode switch
Date: Mon, 27 Apr 2020 07:33:17 +0000
Message-ID: <85483.rc415578112@nixpkgs.nixlore.dev>
In-Reply-To: <85483.rc415231755@nixpkgs.nixlore.dev>
References: <85483@nixpkgs.nixlore.dev> <85483.rc415231755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85483#discussion_r415578112
X-GitHub-Login: lblasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/luajit/default.nix b/pkgs/development/interpreters/luajit/default.nix
> @@ -10,6 +11,7 @@
>  , enableFFI ? true
>  , enableJIT ? true
>  , enableJITDebugModule ? enableJIT
> +, enableGC64 ? false

Nice catch, I think only mode for aarch64 is GC64, but still I will apply the change.
