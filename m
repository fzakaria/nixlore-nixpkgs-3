From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: 1.4.0 -> 1.5.0
Date: Wed, 23 Dec 2015 23:39:13 +0000
Message-ID: <11918.c167009454@nixpkgs.nixlore.dev>
In-Reply-To: <11918@nixpkgs.nixlore.dev>
References: <11918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11918#issuecomment-167009454
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1.5.0 needs to use the bundled LVM for now until llvm 3.7.1 is released see rust-lang/rust#30304, llvm 3.7.1 is already tagged but not announced and no tarball releases available.
