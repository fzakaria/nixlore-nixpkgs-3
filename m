From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: WINE configuration?
Date: Sun, 18 Apr 2021 18:36:17 +0000
Message-ID: <10165.c822039131@nixpkgs.nixlore.dev>
In-Reply-To: <10165@nixpkgs.nixlore.dev>
References: <10165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10165#issuecomment-822039131
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I implemented a solution. The program often does not work from the readonly folder so my solution is basically a script that setups a wineprefix in a folder then install all the (wine)tricks on runtime in that prefix when first running.

I've tested with some games and packaged the best GUI compressor under the sun (7-Zip) in my personal overlay.

https://github.com/lucasew/nixcfg/blob/master/packages/wrapWine.nix

There are some examples in the folder wineApps
