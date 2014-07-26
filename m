From: "kevinburke" <kevinburke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git on OS X has SSL errors
Date: Sat, 26 Jul 2014 03:56:09 +0000
Message-ID: <3332.c50222471@nixpkgs.nixlore.dev>
In-Reply-To: <3332@nixpkgs.nixlore.dev>
References: <3332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3332#issuecomment-50222471
X-GitHub-Login: kevinburke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into this same issue. One fix is to set GIT_SSL_CAINFO=/etc/ssl/certs/ca-bundle.crt (but wherever the cert bundle actually lives on Macs).

Advice from the developers on the "correct" way to solve this problem would be nice (if there is one, or just environment variables forever).
