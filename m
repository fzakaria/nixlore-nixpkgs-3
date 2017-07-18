From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Really obscure rust crash when compiling seemingly innocent library
Date: Tue, 18 Jul 2017 10:09:12 +0000
Message-ID: <27370.c316019092@nixpkgs.nixlore.dev>
In-Reply-To: <27370@nixpkgs.nixlore.dev>
References: <27370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27370#issuecomment-316019092
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin what llvm version is used by upstream rustc? In doubt we are not the only one using the shared `llvm` at least on linux: https://git.archlinux.org/svntogit/community.git/tree/trunk/PKGBUILD?h=packages/rust#n34

Maybe you could try to build `rust` from git on your machine in a nix-shell.
