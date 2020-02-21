From: "nmattia" <nmattia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] niv: reduce the closure size when using the executable
Date: Fri, 21 Feb 2020 19:09:59 +0000
Message-ID: <80644.c589792846@nixpkgs.nixlore.dev>
In-Reply-To: <80644@nixpkgs.nixlore.dev>
References: <80644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80644#issuecomment-589792846
X-GitHub-Login: nmattia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mh, yeah. They're needed to build `cabal2nix` which is then run to generate the nix files then IFDed. Didn't think about that, will need to build it some other way...
