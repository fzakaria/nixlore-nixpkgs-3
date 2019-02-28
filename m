From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm/7/compiler-rt: define CMAKE_*_COMPILER_TARGET unconditionally
Date: Thu, 28 Feb 2019 04:54:55 +0000
Message-ID: <56502.c468137238@nixpkgs.nixlore.dev>
In-Reply-To: <56502@nixpkgs.nixlore.dev>
References: <56502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56502#issuecomment-468137238
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, compiler-rt is a runtime library so it should be hostPlatform. We want it to be taken from targetPackages like the libc is.
