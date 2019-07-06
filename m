From: "mpickering" <mpickering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc debug RTS should not be stripped of debug symbols
Date: Sat, 06 Jul 2019 08:31:05 +0000
Message-ID: <63511.c508908077@nixpkgs.nixlore.dev>
In-Reply-To: <63511@nixpkgs.nixlore.dev>
References: <63511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63511#issuecomment-508908077
X-GitHub-Login: mpickering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I built a version of GHC with the following config:

https://gist.github.com/mpickering/b5dbe374393fb316f616b2111963f2fb

and the debug RTS has the correct dwarf information.
