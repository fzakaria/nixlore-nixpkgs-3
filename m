From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/quake3-server: add default baseq3
Date: Wed, 02 Sep 2026 18:30:23 +0000
Message-ID: <551446.c5514427223@nixpkgs.nixlore.dev>
In-Reply-To: <551446@nixpkgs.nixlore.dev>
References: <551446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551446#issuecomment-5514427223
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260902183023.aiwpJJxN8Sa8pUcOKT21PwtIuAT42GopoQYfsmTN2VU@z>

I may be missing something, but doesn't this change mean I have to `.override()` that quake to combine it with an official quake file?

Taking a second look, this seems to be different from the client where nix fails and tells you to add the one file to the nix store instead of all of them.

Do you happen to know if a server like this can also run games for users of the full game? My memory says no, but that was a long time ago…
