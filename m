From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvmPackages_7.compiler-rt fails to produce output path on armv7l
Date: Fri, 08 May 2020 15:25:37 +0000
Message-ID: <87266.c625869590@nixpkgs.nixlore.dev>
In-Reply-To: <87266@nixpkgs.nixlore.dev>
References: <87266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87266#issuecomment-625869590
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we probably need to add armv7l here:

https://github.com/llvm/llvm-project/blob/b5973d20b388ab7aa7590757177454e17fb2e59b/compiler-rt/cmake/builtin-config-ix.cmake#L27
