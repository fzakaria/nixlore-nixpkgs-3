From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] wxGTK: use GTK 3 by default
Date: Sun, 10 Nov 2019 23:10:10 +0000
Message-ID: <73145.c552245124@nixpkgs.nixlore.dev>
In-Reply-To: <73145@nixpkgs.nixlore.dev>
References: <73145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73145#issuecomment-552245124
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't know how aggressive we should be in switching to GTK3. Should I apply the patches Debian and Fedora have written to add GTK3 support to the packages that don't officially support it?

@lopsided98 Absolutely, as a gtk maintainer in nixpkgs I'm always glad to come upon these patches where needed :+1:  Though if the package appears completely unused and unmaintained, feel free to remove it in a separate PR.
