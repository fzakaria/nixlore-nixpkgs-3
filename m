From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: make libLLVM.so instead of many .so files
Date: Thu, 04 Feb 2016 01:50:40 +0000
Message-ID: <12759.c179570085@nixpkgs.nixlore.dev>
In-Reply-To: <12759@nixpkgs.nixlore.dev>
References: <12759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12759#issuecomment-179570085
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been using clang with this patch in a nix-shell for the past couple of days, and it is an order of magnitude faster than before. I understand it's tricky to fundamentally change the way LLVM is linked, but we can't pass up a performance improvement like this. We need to make this happen.
