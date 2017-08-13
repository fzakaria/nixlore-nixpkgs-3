From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Discussion] Compiler Testing
Date: Sun, 13 Aug 2017 21:19:47 +0000
Message-ID: <28247.c322068213@nixpkgs.nixlore.dev>
In-Reply-To: <28247@nixpkgs.nixlore.dev>
References: <28247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28247#issuecomment-322068213
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe it could be `hello_by_stdenv` attribute set with a derivation for
each `stdenv` case produced by explicitly passing `stdenv`? Getting all
these to build would already be a good sanity check.
