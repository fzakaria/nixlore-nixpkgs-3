From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: document how to install dictionaries
Date: Sun, 25 Oct 2026 01:17:40 +0000
Message-ID: <71278.c6391848110@nixpkgs.nixlore.dev>
In-Reply-To: <71278@nixpkgs.nixlore.dev>
References: <71278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71278#issuecomment-6391848110
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * LibreOffice: TBD

LibreOffice [already adds](https://github.com/NixOS/nixpkgs/blob/3ec636362e1816bc2f0888fa0fa2c69f1bc9e504/pkgs/applications/office/libreoffice/wrapper.nix#L82-L95) `DICPATH` to its wrapper and it works for me with Hunspell.
