From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: nixos-assimilate: Turn currently running system into NixOS
Date: Fri, 22 Aug 2014 00:27:22 +0000
Message-ID: <2079.c53006652@nixpkgs.nixlore.dev>
In-Reply-To: <2079@nixpkgs.nixlore.dev>
References: <2079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2079#issuecomment-53006652
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Straight shell scripts are going to be a major headache to maintain, not only do we need to re-implement blivet, but we also will have to handle all the platform-specifics regarding to external commands. I choose Python because there was blivet available (and as Fedora is using this for storage setup, it's already well tested) and it is available on all major distros, if I were free to choose the language, I'd have gone for Haskell.
