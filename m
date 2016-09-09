From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim does not work on macOS 10.12 Sierra
Date: Fri, 09 Sep 2016 14:24:52 +0000
Message-ID: <18466.c245928174@nixpkgs.nixlore.dev>
In-Reply-To: <18466@nixpkgs.nixlore.dev>
References: <18466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18466#issuecomment-245928174
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, according to Homebrew/homebrew-core#1957 jemalloc is actually broken in Homebrew right now. So the real question is: how on Earth does neovim from Homebrew work 😕.
