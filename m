From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Do we need LLVM 3.3 through 3.7 in nixpkgs?
Date: Mon, 11 Jan 2016 10:29:37 +0000
Message-ID: <12310.c170501650@nixpkgs.nixlore.dev>
In-Reply-To: <12310@nixpkgs.nixlore.dev>
References: <12310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12310#issuecomment-170501650
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

3.6 is used by `pythonPackages.llvmlite` which is essential for the JIT compiler `pythonPackages.numba`.
