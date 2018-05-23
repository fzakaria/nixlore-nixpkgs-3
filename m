From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] llvm: factor out compiler-rt, fix libstdcxxStdenv sanitizer headers
Date: Wed, 23 May 2018 15:49:11 +0000
Message-ID: <39743.c391397949@nixpkgs.nixlore.dev>
In-Reply-To: <39743@nixpkgs.nixlore.dev>
References: <39743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39743#issuecomment-391397949
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK rebased on some careful cherry-picks so there's no conflicts. If we can make `clang` not depend on `compiler-rt`, then we can build `compiler-rt` with the newly-built clang, which will be good (nearly sufficient!) for cross compilation.
