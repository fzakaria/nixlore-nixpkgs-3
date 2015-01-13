From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use a newer transformers/mtl than the one bundled with GHC
Date: Tue, 13 Jan 2015 13:45:35 +0000
Message-ID: <5649.c69745571@nixpkgs.nixlore.dev>
In-Reply-To: <5649@nixpkgs.nixlore.dev>
References: <5649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5649#issuecomment-69745571
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti FWIW, I'm not sure your analysis is fully correct here. Overriding core packages seems to work just fine for `cabal-install`, especially for "sandboxed" environments. And FWIW, it seems like even we can do it now with haskellng.
