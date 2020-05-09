From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mindustry: init
Date: Sat, 09 May 2020 09:39:07 +0000
Message-ID: <85634.r408633828@nixpkgs.nixlore.dev>
In-Reply-To: <85634@nixpkgs.nixlore.dev>
References: <85634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85634#pullrequestreview-408633828
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It'd be cool to have `maps` and `mods` options of type list of paths. Then we could package the best ones in an overlay.

But this would require separating the mods and maps directories from the stateDir (hoping the server doesn't somehow need write access to them)

Edit: shouldn't there be a meta.maintainers in the module too?
