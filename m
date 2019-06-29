From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aarch64: llvm 7 fails to build on `staging-next`
Date: Sat, 29 Jun 2019 18:45:02 +0000
Message-ID: <56245.c506978805@nixpkgs.nixlore.dev>
In-Reply-To: <56245@nixpkgs.nixlore.dev>
References: <56245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56245#issuecomment-506978805
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disabling libpfm did the trick.  I wonder what the consequences are of removing libpfm on aarch64?
