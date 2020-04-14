From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add libedit to clang-tools-extra
Date: Tue, 14 Apr 2020 10:54:35 +0000
Message-ID: <85217.c613370328@nixpkgs.nixlore.dev>
In-Reply-To: <85217@nixpkgs.nixlore.dev>
References: <85217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85217#issuecomment-613370328
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Clang-tools extra is not actually a separate package, and consists of extracting the source into the clang build https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/llvm/10/clang/default.nix

Looks like all versions should get it but I didn't check; https://reviews.llvm.org/D2200

Or do we deliberately minimize the clang dependencies? @ggreif @dtzWill - because git blame on 10 and 9
