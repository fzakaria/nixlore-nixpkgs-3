From: "gilligan" <gilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openssl.bin depends on perl because of c_rehash
Date: Sat, 29 Oct 2016 12:21:00 +0000
Message-ID: <19965.c257088678@nixpkgs.nixlore.dev>
In-Reply-To: <19965@nixpkgs.nixlore.dev>
References: <19965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19965#issuecomment-257088678
X-GitHub-Login: gilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> BTW, another big dependency is python, referred only from lib/node_modules/npm/node_modules/node-gyp/gyp but I know too little about nodejs to get into such internals.

Yep, I have a PR for that ready. It adds a `slim` variation that packages node without npm. Which is a common variation anyway.
