From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build of NixPkgs manual is broken
Date: Thu, 31 Jan 2019 21:31:59 +0000
Message-ID: <55014.c459514034@nixpkgs.nixlore.dev>
In-Reply-To: <55014@nixpkgs.nixlore.dev>
References: <55014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55014#issuecomment-459514034
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, this was added to 

https://github.com/NixOS/nixpkgs/blob/c0d3182f79101ab28ac67d7f39ef62f7b101786c/doc/default.nix#L32-L37

in https://github.com/NixOS/nixpkgs/pull/53055 but the `Makefile` was forgotten.

cc @tazjin
