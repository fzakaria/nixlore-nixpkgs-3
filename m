From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: newlib is missing hardware floating support
Date: Wed, 28 Nov 2018 21:42:24 +0000
Message-ID: <51184.c442615316@nixpkgs.nixlore.dev>
In-Reply-To: <51184@nixpkgs.nixlore.dev>
References: <51184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51184#issuecomment-442615316
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See http://llvm.org/doxygen/classllvm_1_1Triple.html, http://llvm.org/doxygen/Triple_8h_source.html, http://llvm.org/doxygen/Triple_8cpp.html, http://llvm.org/doxygen/Triple_8cpp_source.html .

GNU config thinks "kernel-os" rather than "os-environment", which causes your `arm-unknown-none-gnueabihf` build error.
