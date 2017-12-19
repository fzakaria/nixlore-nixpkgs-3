From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: Daedalus wallet
Date: Tue, 19 Dec 2017 08:31:48 +0000
Message-ID: <32516.c352674059@nixpkgs.nixlore.dev>
In-Reply-To: <32516@nixpkgs.nixlore.dev>
References: <32516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32516#issuecomment-352674059
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ixmatus I've thought that packages in `nixpkgs` shouldn't use a pinned version of `nixpkgs` but use packages from that same `nixpkgs`. Or are there some packages in `nixpkgs` that use dependencies from a pinned version of `nixpkgs`? Could you provide an example? To me, that would sound a bit weird.

I didn't yet try that command you provided, I'd expect it to run successfully. But I'm trying to package Daedalus for nixpkgs, so it's a slightly different matter, as far as I understand.
