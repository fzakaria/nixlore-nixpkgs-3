From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Really obscure rust crash when compiling seemingly innocent library
Date: Tue, 18 Jul 2017 18:35:31 +0000
Message-ID: <27370.c316157461@nixpkgs.nixlore.dev>
In-Reply-To: <27370@nixpkgs.nixlore.dev>
References: <27370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27370#issuecomment-316157461
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried switching on `forceBundledLLVM` (and disabling `--enable-llvm-link-shared` which I think is required if you force the bundled LLVM) and it doesn't help; in fact it gives a less useful error message because I guess errors in this space improved in LLVM 4 😄
