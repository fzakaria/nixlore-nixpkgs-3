From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome3.geary: 0.12.4 -> 0.13.1
Date: Fri, 22 Feb 2019 19:05:29 +0000
Message-ID: <56165.c466510011@nixpkgs.nixlore.dev>
In-Reply-To: <56165@nixpkgs.nixlore.dev>
References: <56165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56165#issuecomment-466510011
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thought `enchant` defaulted to 2.

It does not; not yet. We probably want to go the Arch way and patch the old apps (the API breakage is minor) but I did not have time to do it yet.
 
> Didn't look to see if they actually used `gobject-introspection` anymore.
> Thanks for the patch.

Yeah, I was wondering what would pure Vala app need `g-i` for. Turns out they used to generate GIR and then Vapi from WebkitGtk headers.
