From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cabal-install can't find ar
Date: Sun, 23 Jun 2019 12:29:08 +0000
Message-ID: <55995.c504747141@nixpkgs.nixlore.dev>
In-Reply-To: <55995@nixpkgs.nixlore.dev>
References: <55995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55995#issuecomment-504747141
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, running in nix-shell fixes the issue. But why is the behaviour in nix-shell different from what you get by putting cabal-install in `environment.systemPackages` ? Is that intentional?
