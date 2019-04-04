From: "tg-x" <tg-x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: invalid instruction in libmpir
Date: Thu, 04 Apr 2019 09:50:02 +0000
Message-ID: <58950.c479830021@nixpkgs.nixlore.dev>
In-Reply-To: <58950@nixpkgs.nixlore.dev>
References: <58950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58950#issuecomment-479830021
X-GitHub-Login: tg-x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

after some digging around found `nix-build --check` which is not even documented in the man page, but does not seem to work either: https://github.com/NixOS/nix/issues/493

yes, that's what I ended up doing, modifying the pkg in a local checkout
