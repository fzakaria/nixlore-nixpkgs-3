From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stdenv: prune libtool files by default
Date: Sun, 09 Dec 2018 08:38:45 +0000
Message-ID: <51767.c445520210@nixpkgs.nixlore.dev>
In-Reply-To: <51767@nixpkgs.nixlore.dev>
References: <51767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51767#issuecomment-445520210
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:+1: on enabling by default. This seems like a pretty common issue, just recently upgrading [`hunspell`](https://github.com/NixOS/nixpkgs/issues/51297#issuecomment-443922832), [`cyrus_sasl`](https://github.com/NixOS/nixpkgs/pull/51651) and [`iptables`](https://github.com/NixOS/nixpkgs/pull/51252#issuecomment-445512680) caused downstream failures due to new `-l`s in the .la files. So there's definitely a risk with plain upgrades too.
