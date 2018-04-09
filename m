From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rabbitmq-server: 3.6.10 -> 3.6.15 (and various improvements)
Date: Mon, 09 Apr 2018 18:30:25 +0000
Message-ID: <35194.c379849328@nixpkgs.nixlore.dev>
In-Reply-To: <35194@nixpkgs.nixlore.dev>
References: <35194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35194#issuecomment-379849328
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is ${stdenv.lib.getBin stdenv.cc.libc}/bin/getconf supposed to exist everywhere or is it a glibc thing?

@matthewbauer @dtzWill would know the answer better than I. See https://github.com/NixOS/nixpkgs/issues/37056 for analogous concerns regarding libraries.
