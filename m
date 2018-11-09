From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustc: build with system llvm and jemalloc
Date: Fri, 09 Nov 2018 09:14:52 +0000
Message-ID: <49557.c437297993@nixpkgs.nixlore.dev>
In-Reply-To: <49557@nixpkgs.nixlore.dev>
References: <49557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49557#issuecomment-437297993
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @alyssais do you know if they install a jemalloc by default in homebrew?

Homebrew doesn't install anything "by default". The only things that'll get a Homebrew jemalloc are formulae that have `depends_on "jemalloc"` (`brew uses jemalloc`).

I don't [see](https://github.com/Homebrew/homebrew-core/search?q=jemalloc&unscoped_q=jemalloc) anything Rust or LLVM-related.
