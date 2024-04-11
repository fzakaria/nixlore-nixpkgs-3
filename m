From: "diptorupd" <diptorupd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request intel oneapi
Date: Thu, 11 Apr 2024 20:23:06 +0000
Message-ID: <74148.c2050463550@nixpkgs.nixlore.dev>
In-Reply-To: <74148@nixpkgs.nixlore.dev>
References: <74148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74148#issuecomment-2050463550
X-GitHub-Login: diptorupd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The open-source version of the compiler can support Nvidia and AMD devices out of the box along with Intel devices.
> 
I think the https://github.com/NixOS/nixpkgs/blob/nixos-23.11/pkgs/development/compilers/llvm/17/llvm/default.nix can be the starting point to build a dpcpp nix package, but instead of using upstream LLVM the https://github.com/intel/llvm repository can be used.
