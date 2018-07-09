From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] NodeJS: 10.5.0 -> 10.6.0
Date: Mon, 09 Jul 2018 10:03:26 +0000
Message-ID: <43250.c403427657@nixpkgs.nixlore.dev>
In-Reply-To: <43250@nixpkgs.nixlore.dev>
References: <43250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43250#issuecomment-403427657
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> d'oh :)

No worries :)

It's on staging because nodejs `10.6.0` required a `libuv` upgrade and `libuv` causes lots of rebuilding.
That's what caused your aarch64 build failure btw.
