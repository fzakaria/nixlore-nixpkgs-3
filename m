From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luajit: Expose build options, enable JIT debug module
Date: Wed, 12 Feb 2020 21:48:43 +0000
Message-ID: <79194.c585434774@nixpkgs.nixlore.dev>
In-Reply-To: <79194@nixpkgs.nixlore.dev>
References: <79194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79194#issuecomment-585434774
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sorry for delay, I don't think we have to map every option in nix. Like not sure `enableJIT` would be common enough to warrant its own flag ?
Valgrind and Gdb could go under the same flag `Debug`. One cqn override XCFLAGS.
