From: "lblasc" <lblasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/60] glibc: 2.27 -> 2.30 WIP
Date: Sat, 24 Aug 2019 08:49:57 +0000
Message-ID: <66528.c524533469@nixpkgs.nixlore.dev>
In-Reply-To: <66528@nixpkgs.nixlore.dev>
References: <66528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66528#issuecomment-524533469
X-GitHub-Login: lblasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Spent few hours debugging `libunistring` tests, for now no luck, seems like failures are related to gnulib version used in this lib. I've disabled tests for now.

Did rebase, also added latest work from #66748.
