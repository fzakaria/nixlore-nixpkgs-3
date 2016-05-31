From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Update unmaintained packages
Date: Tue, 31 May 2016 11:07:59 +0000
Message-ID: <15856.c222658149@nixpkgs.nixlore.dev>
In-Reply-To: <15856@nixpkgs.nixlore.dev>
References: <15856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15856#issuecomment-222658149
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The postfix update isn't the newest version (`3.1.1`)
There's a imcompat change according to their [3.1 releasenotes](http://cdn.postfix.johnriley.me/mirrors/postfix-release/official/postfix-3.1.1.RELEASE_NOTES) :

> [Incompat 20150719] The default Diffie-Hellman non-export prime was updated from 1024 to 2048 bits, because SMTP clients are starting to reject TLS handshakes with primes smaller than 2048 bits.

So this possibly needs review?
