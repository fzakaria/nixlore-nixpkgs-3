From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pulseaudio: tcp streaming & zeroconf
Date: Mon, 18 Jul 2016 20:45:18 +0000
Message-ID: <16713.c233453065@nixpkgs.nixlore.dev>
In-Reply-To: <16713@nixpkgs.nixlore.dev>
References: <16713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16713#issuecomment-233453065
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Personally, I would need another option for streaming over unix sockets with anonymous access but I can implement that myself later.

That would be nice.
Do you know how to embiggen (hurr hurr) the buffer of the pulse streaming server? It stutters over Wifi sometimes. How do you solve that?
