From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: fix cross-compilation
Date: Thu, 29 Nov 2018 20:19:28 +0000
Message-ID: <51226.c442978989@nixpkgs.nixlore.dev>
In-Reply-To: <51226@nixpkgs.nixlore.dev>
References: <51226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51226#issuecomment-442978989
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer if you look at http://llvm.org/doxygen/classllvm_1_1Triple.html it does use the lower case names for those. I'm fine with changing it, but just want to be clear that LLVM may not consistently be upper-case about this either.
