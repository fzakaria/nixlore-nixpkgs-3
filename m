From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Do we need LLVM 3.3 through 3.7 in nixpkgs?
Date: Mon, 11 Jan 2016 09:49:55 +0000
Message-ID: <12310.c170491103@nixpkgs.nixlore.dev>
In-Reply-To: <12310@nixpkgs.nixlore.dev>
References: <12310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12310#issuecomment-170491103
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Haskell compilers also work with only one particular version of LLVM, so older compilers do need older versions of LLVM (iff the llvm code generator is used). Not sure whether that's a compelling reason to keep old LLVMs around, but, well, there it is.
