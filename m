From: "DanielSiepmann" <DanielSiepmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pidgin: better plugin support
Date: Fri, 26 Aug 2022 12:13:49 +0000
Message-ID: <8999.c1228414810@nixpkgs.nixlore.dev>
In-Reply-To: <8999@nixpkgs.nixlore.dev>
References: <8999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8999#issuecomment-1228414810
X-GitHub-Login: DanielSiepmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From my understanding: Pidgin is not intended to work with nix in that regard. Nix already patches pidgin to support plugins the nix way. I guess pidgin also needs to be patched in order to add the sources (images) from plugins to its own search path: https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/instant-messengers/pidgin/add-search-path.patch
