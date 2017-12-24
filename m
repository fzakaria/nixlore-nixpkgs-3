From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "ar: command not found" in cross-compiling glibc-2.26-75-armv6l-unknown-linux-gnueabihf-armv6l-unknown-linux-gnueabihf
Date: Sun, 24 Dec 2017 07:20:50 +0000
Message-ID: <33023.c353769602@nixpkgs.nixlore.dev>
In-Reply-To: <33023@nixpkgs.nixlore.dev>
References: <33023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33023#issuecomment-353769602
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is fixed with https://github.com/NixOS/nixpkgs/pull/26805. Cross compilation is completely unreliable until that lands.
