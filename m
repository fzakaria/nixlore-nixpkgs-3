From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.compiler-rt-libc: disable arm optimized fp
Date: Tue, 29 Dec 2026 09:00:26 +0000
Message-ID: <607760.c8180236918@nixpkgs.nixlore.dev>
In-Reply-To: <607760@nixpkgs.nixlore.dev>
References: <607760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607760#issuecomment-8180236918
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Agreed about minimality, but this PR disables optimizations to get things to compile. It might be better to patch the syntax to be the thing GCC accepts?

Sounds like an unavoidable question for upstream: "Is your assembly code supposed to compile with GCC? Or do you officially write that code only for LLVM?"

I wonder though if the @NixOS/llvm team would like to ask upstream this by themselves. Let's wait for their reply for a few days..
