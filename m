From: "red-hood" <red-hood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] microsoft-gsl: 4.2.2 -> 5.0.1, fix build with clang
Date: Wed, 30 Dec 2026 15:54:54 +0000
Message-ID: <607742.c8226442602@nixpkgs.nixlore.dev>
In-Reply-To: <607742@nixpkgs.nixlore.dev>
References: <607742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607742#issuecomment-8226442602
X-GitHub-Login: red-hood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on aarch64-darwin: applied this PR (0d33ca4) to nixpkgs-unstable (c844c73). With clang 23.1.7, microsoft-gsl 5.0.1 builds and all 15 tests pass. onnxruntime 1.32.0 and python3.14-onnxruntime build against it. I only checked that they build, not onnxruntime at runtime.

(Build and comment done with Claude Code.)
