From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghc{822,863}Binary: fix to work w/musl again, __strdup -> strdup
Date: Sun, 17 Mar 2019 20:57:55 +0000
Message-ID: <57784.c473714047@nixpkgs.nixlore.dev>
In-Reply-To: <57784@nixpkgs.nixlore.dev>
References: <57784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57784#issuecomment-473714047
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does not impact non-musl :+1: 

Non-blocking question: this seems to be the host runtime system, which will be linked into stage1. Can't stage1 use glibc and emit a musl stage2?
