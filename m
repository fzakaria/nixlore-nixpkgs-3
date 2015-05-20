From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libncurses.so.5 link disappeared from ncurses derivation after "staging" merge
Date: Wed, 20 May 2015 16:34:44 +0000
Message-ID: <7810.c103951599@nixpkgs.nixlore.dev>
In-Reply-To: <7810@nixpkgs.nixlore.dev>
References: <7810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7810#issuecomment-103951599
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Warbo: it hasn't been solved yet on any branch AFAIK. Note that ncurses changes are a mass rebuild, I think, due some bogus build-time dependency chains, so it should go through staging.
