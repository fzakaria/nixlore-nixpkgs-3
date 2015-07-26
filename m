From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipelight: Add support for 32 bit linux.
Date: Sun, 26 Jul 2015 14:23:05 +0000
Message-ID: <9000.c124996663@nixpkgs.nixlore.dev>
In-Reply-To: <9000@nixpkgs.nixlore.dev>
References: <9000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9000#issuecomment-124996663
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is what was intended (formerly this package was passed gcc_multi and the build broke
on 32 bit through an explicit nix error message as gcc_multi is intended for 64 bit machine).

However not yet tested on my 64 bit machine. Will do as soon as I come back home from vacation. Can ping you back then and / or update this pull requested as required.

I'm using pipelight principally for silverlight used through firefox. Work fine now on my 32 bits laptop.
