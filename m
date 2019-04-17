From: "maxkrieger" <maxkrieger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LaTeX cards in Anki render blank
Date: Wed, 17 Apr 2019 21:06:51 +0000
Message-ID: <59091.c484261646@nixpkgs.nixlore.dev>
In-Reply-To: <59091@nixpkgs.nixlore.dev>
References: <59091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59091#issuecomment-484261646
X-GitHub-Login: maxkrieger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed it somehow. Possibly was the lines I added to my `configuration.nix`:
```nix
{
  fonts.enableFontDir = true;
  fonts.enableGhostscriptFonts = true;
  fonts.enableDefaultFonts = true;
}
```
