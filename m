From: "gridaphobe" <gridaphobe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcxx[abi]: use clang-override stdenv to build
Date: Mon, 23 Mar 2015 15:19:43 +0000
Message-ID: <6942.c85046253@nixpkgs.nixlore.dev>
In-Reply-To: <6942@nixpkgs.nixlore.dev>
References: <6942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6942#issuecomment-85046253
X-GitHub-Login: gridaphobe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra IIUC this will force building `libcxx[abi]` with the default cc instead of the newly-built clang. I think this is fine though, http://libcxx.llvm.org/ suggests that `libcxx` can be built by clang or gcc, and testing on my nixos server confirms.
