From: "nwf" <nwf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.compiler-rt-libc: disable arm optimized fp
Date: Tue, 29 Dec 2026 00:11:00 +0000
Message-ID: <607760.c8168764617@nixpkgs.nixlore.dev>
In-Reply-To: <607760@nixpkgs.nixlore.dev>
References: <607760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607760#issuecomment-8168764617
X-GitHub-Login: nwf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agreed about minimality, but this PR disables optimizations to get things to compile.  It might be better to patch the syntax to be the thing GCC accepts?
