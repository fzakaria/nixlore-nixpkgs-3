From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fontconfig ignoring fonts installed with nix-env
Date: Sat, 13 Jun 2015 12:01:10 +0000
Message-ID: <8318.c111702244@nixpkgs.nixlore.dev>
In-Reply-To: <8318@nixpkgs.nixlore.dev>
References: <8318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8318#issuecomment-111702244
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman The first one uses `fc-cache` from the nix store, the second one uses the system `fc-cache` (this is not NixOS). I’m just trying to say that the directory is there and the fonts are visible. I don’t understand why fontconfig from the store doesn’t even try to read the directory, since it’s clearly told to do so in its config.
