From: "a1russell" <a1russell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwarf-fortress: add phoebus
Date: Sun, 29 Nov 2015 23:34:11 +0000
Message-ID: <11301.c160481294@nixpkgs.nixlore.dev>
In-Reply-To: <11301@nixpkgs.nixlore.dev>
References: <11301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11301#issuecomment-160481294
X-GitHub-Login: a1russell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@the-kenny Thanks much for the clarification. It makes quite a bit more sense now. Basically the theme code should go into phoebus.nix in another directory, which should be imported by an override.

I haven't really tried splitting things into multiple files yet, so I'll contemplate to see if I can figure out exactly what you are meaning and how to accomplish it. I'll put the new approach in a new branch I think.
