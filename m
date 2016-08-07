From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "stack --nix" can't link postgresql-simple in recent versions of Nixpkgs
Date: Sun, 07 Aug 2016 09:24:25 +0000
Message-ID: <17575.c238072502@nixpkgs.nixlore.dev>
In-Reply-To: <17575@nixpkgs.nixlore.dev>
References: <17575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17575#issuecomment-238072502
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems more likely that some `ld` change now makes pgsql require linking against a few openssl symbols.
