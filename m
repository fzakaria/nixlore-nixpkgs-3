From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim: Should statically link against jemalloc on OSX
Date: Fri, 07 Jul 2017 20:43:45 +0000
Message-ID: <27223.c313788342@nixpkgs.nixlore.dev>
In-Reply-To: <27223@nixpkgs.nixlore.dev>
References: <27223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27223#issuecomment-313788342
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jamessan As indicated in https://github.com/jemalloc/jemalloc/issues/895#issuecomment-313786483, there is no issue (other than a program design failure in the case of neovim). 

This is just guessing a solution based on incomplete analysis. As such, I kindly request you to close this issue again.

It will likely take a single person at least one week of work to fix Neovim, if not much more (since the issue is already open for at least one month). Nobody needs to fix jemalloc. 

People working on Nixpkgs certainly have no business fixing this problem.
