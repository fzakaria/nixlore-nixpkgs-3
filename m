From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] LLVM, clang, and lldb 3.6
Date: Fri, 06 Mar 2015 11:08:05 +0000
Message-ID: <6668.c77543039@nixpkgs.nixlore.dev>
In-Reply-To: <6668@nixpkgs.nixlore.dev>
References: <6668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6668#issuecomment-77543039
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that these clang problems are already on master with 3.5. http://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.libcxxabi.x86_64-linux

Superficially, I don't see why clang should (try to) link stuff against libs from gcc.
