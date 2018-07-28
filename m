From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xkbvalidate does not consult the services.xserver.xkbDir option
Date: Sat, 28 Jul 2018 19:03:54 +0000
Message-ID: <31138.c408628644@nixpkgs.nixlore.dev>
In-Reply-To: <31138@nixpkgs.nixlore.dev>
References: <31138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31138#issuecomment-408628644
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am trying to add a new symbol file, but merging xkeyboard config with anything else is a nightmare, and replacing it with something else cause way too much recompilation to be practical.  This might be one of the cases where relying on a standard [ath makes sense, unless we could have each program compilation be independent of the xkb directory.
