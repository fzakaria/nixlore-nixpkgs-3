From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] glibc: add patch to use utf-8 when LANG is unset
Date: Thu, 09 May 2019 17:58:06 +0000
Message-ID: <61202.c491004577@nixpkgs.nixlore.dev>
In-Reply-To: <61202@nixpkgs.nixlore.dev>
References: <61202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61202#issuecomment-491004577
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference, this is what musl already does:

https://wiki.musl-libc.org/functional-differences-from-glibc.html#Default-locale
