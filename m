From: "dingxiangfei2009" <dingxiangfei2009@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustc with musl target
Date: Fri, 18 Oct 2019 03:45:17 +0000
Message-ID: <71195.c543480767@nixpkgs.nixlore.dev>
In-Reply-To: <71195@nixpkgs.nixlore.dev>
References: <71195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71195#issuecomment-543480767
X-GitHub-Login: dingxiangfei2009
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you are looking at cross-compilating with `rustc`, maybe you can check out https://github.com/tenx-tech/cargo2nix

Although, one major blocker with compiling musl binaries is that `openssl` on musl stops building at the moment, and it unfortunately prevents any meaningful networking application from being built.
