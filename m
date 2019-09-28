From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: packaging request: texlab
Date: Sat, 28 Sep 2019 18:09:16 +0000
Message-ID: <67934.c536212213@nixpkgs.nixlore.dev>
In-Reply-To: <67934@nixpkgs.nixlore.dev>
References: <67934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67934#issuecomment-536212213
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wanted to package texlab as well and I've encountered exactly the same errors .I've found out though that 8 days ago, [ducc was released on crates.io](https://crates.io/crates/ducc). [I've suggested citeproc to use it](https://github.com/latex-lsp/citeproc/pull/1) and I intend to try to build texlab when that's updated ~but [I get some build errors](https://github.com/latex-lsp/texlab/issues/97) which are not related to any of the dependencies updates.~ but I'm not sure whether it'll be worth it to wait for the next release. See discussion here: https://github.com/latex-lsp/texlab/issues/97#issuecomment-536212624
