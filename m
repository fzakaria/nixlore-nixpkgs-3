From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.stdenv: use minimal python to bootstrap clang
Date: Mon, 12 Dec 2016 12:06:36 +0000
Message-ID: <21078.c266415666@nixpkgs.nixlore.dev>
In-Reply-To: <21078@nixpkgs.nixlore.dev>
References: <21078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21078#issuecomment-266415666
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not really just a minimal python, things might not work if you do more then run a python script that uses the standard library. Might be better not to expose it in all-packages.nix

I'm working on some other changes that, together with this, will get rid of `curl` and `openssl`.
