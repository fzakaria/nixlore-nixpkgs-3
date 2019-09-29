From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] llvmPackages_9: init
Date: Sun, 29 Sep 2019 09:01:32 +0000
Message-ID: <69115.r294674232@nixpkgs.nixlore.dev>
In-Reply-To: <69115@nixpkgs.nixlore.dev>
References: <69115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69115#pullrequestreview-294674232
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Nix code seems good, and whole `llvmPackages_9` builds for me on `x86_64`.  I tested the compiler by building a few projects with it, and mesa-19.2.0 with llvm_9.  I believe we can defer further improvement to later.

Reviewed-by: vcunat <vcunat@users.noreply.github.com>
