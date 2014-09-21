From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell-libmpd: bump to 0.9.0.1
Date: Sun, 21 Sep 2014 11:42:44 +0000
Message-ID: <4190.c56296347@nixpkgs.nixlore.dev>
In-Reply-To: <4190@nixpkgs.nixlore.dev>
References: <4190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4190#issuecomment-56296347
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

xmonad-extras is the only other package that nominally depends on libmpd, but it
does not actually use it and so should be unaffected in any case.
