From: "ggreif" <ggreif@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_10: rc2 -> rc3
Date: Fri, 06 Mar 2020 08:56:40 +0000
Message-ID: <81819.c595668505@nixpkgs.nixlore.dev>
In-Reply-To: <81819@nixpkgs.nixlore.dev>
References: <81819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81819#issuecomment-595668505
X-GitHub-Login: ggreif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Meinersbur may I reach out to you because of the above build error? https://github.com/llvm/llvm-project/commit/d7afdb596e865c11b853d8c5df7d96d594170e1c looks like a relevant commit for debugging this, but I am not knowledgeable enough about its mechanics. The major question is whether Polly is in `clang` by default and how it should be activated via `cmake` if not.
