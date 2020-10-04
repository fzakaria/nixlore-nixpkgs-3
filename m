From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fonts: provide opentype files for X11 bitmap fonts
Date: Sun, 04 Oct 2020 01:20:03 +0000
Message-ID: <75160.c703185203@nixpkgs.nixlore.dev>
In-Reply-To: <75160@nixpkgs.nixlore.dev>
References: <75160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75160#issuecomment-703185203
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the only thing preventing this from getting closed seem to be `proggyfonts` because of its bad conversion result.

How do we want to proceed with this?

- keep this open until proggyfonts provides some OTFs upstream
- close the issue regardless of proggyfonts and maybe add a comment in its Nix expression
- close this but drop proggyfonts from nixpkgs
