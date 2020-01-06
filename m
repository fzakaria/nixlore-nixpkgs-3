From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: closures of cross packages include build packages
Date: Mon, 06 Jan 2020 06:47:01 +0000
Message-ID: <53424.c571025320@nixpkgs.nixlore.dev>
In-Reply-To: <53424@nixpkgs.nixlore.dev>
References: <53424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53424#issuecomment-571025320
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GCC doesn't strip in cross-compilation variant: 
https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/gcc/8/default.nix#L22-L24
