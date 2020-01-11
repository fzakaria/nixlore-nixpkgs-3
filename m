From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glibc: fix cross compilation build failure (again)
Date: Sat, 11 Jan 2020 21:39:36 +0000
Message-ID: <77525.c573356802@nixpkgs.nixlore.dev>
In-Reply-To: <77525@nixpkgs.nixlore.dev>
References: <77525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77525#issuecomment-573356802
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There was another out of bounds that needed fixing. I've tested this as far as building `pkgsCross.riscv64.hello` with the patches only included in cross-build glibc. It should be ready now. Sorry for the mess.
