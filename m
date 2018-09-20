From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] llvm7
Date: Thu, 20 Sep 2018 16:07:32 +0000
Message-ID: <46888.c423240866@nixpkgs.nixlore.dev>
In-Reply-To: <46888@nixpkgs.nixlore.dev>
References: <46888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46888#issuecomment-423240866
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`libatomic` is a gcc library. Clang default is to be built to use it on Linux, and to use `compiler-rt` on other OSes. This is configurable with CMake option `CLANG_DEFAULT_RTLIB` at build time, and with the command line argument `-rtlib` at run time.
