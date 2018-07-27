From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] darwin.Libsystem: export i386 symbols
Date: Fri, 27 Jul 2018 15:23:24 +0000
Message-ID: <23432.c408452229@nixpkgs.nixlore.dev>
In-Reply-To: <23432@nixpkgs.nixlore.dev>
References: <23432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23432#issuecomment-408452229
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin 
Unfortunately I am unable to bootstrap this so that we can compile an i386 version of libresolve and such. I was looking into splitting symbol list generation into a separate branch https://github.com/veprbl/nixpkgs/tree/libsystem_symbols, but I never managed to test it properly before I could submit a PR. The main problem is that the rebuilds are massive, I can't really do all of them on my laptop.
