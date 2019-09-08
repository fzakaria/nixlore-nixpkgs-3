From: "jollheef" <jollheef@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Request: Update v8 to 7.6.48+
Date: Sun, 08 Sep 2019 09:27:07 +0000
Message-ID: <68290.c529185805@nixpkgs.nixlore.dev>
In-Reply-To: <68290@nixpkgs.nixlore.dev>
References: <68290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68290#issuecomment-529185805
X-GitHub-Login: jollheef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I found frida quite hard to package in a pure way.

Currently, I'm building each of submodules separately (not using main repo Makefile). In this way, there will be (at least, there's no right now) no purity issues.

> I ended up with this: https://nixos.wiki/wiki/Frida

Thanks, it'll be helpful till I'll get Frida to nixpkgs.
