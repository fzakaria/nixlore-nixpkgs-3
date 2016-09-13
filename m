From: "zchee" <zchee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim does not work on macOS 10.12 Sierra
Date: Tue, 13 Sep 2016 07:22:52 +0000
Message-ID: <18466.c246597148@nixpkgs.nixlore.dev>
In-Reply-To: <18466@nixpkgs.nixlore.dev>
References: <18466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18466#issuecomment-246597148
X-GitHub-Login: zchee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kirelagin Sorry, this threads is already understood cause?
If not, See https://github.com/jemalloc/jemalloc/pull/427.

FYI, I was tried use tcmalloc instead of jemalloc(in another matter) for Neovim, but same results.
Also solved the same patch, See https://github.com/gperftools/gperftools/issues/827.

It's on the native Darwin. I have not used NixOS.
If this thread talking about the different topic, sorry, ignore it.
