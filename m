From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHCJS versioning
Date: Wed, 24 Jan 2018 11:44:05 +0000
Message-ID: <34217.c360105734@nixpkgs.nixlore.dev>
In-Reply-To: <34217@nixpkgs.nixlore.dev>
References: <34217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34217#issuecomment-360105734
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ElvishJerricco at LumiGuide we use `miso` with the `ghcjsHEAD` package set. So *we* wouldn't mind if the current `ghcjs` (7.10) package set is dropped to ease maintenance costs. 

@peti I would be very happy with a single well maintained `ghcjsHEAD` package set (targeting the 8.2 branch).

I think we should consider having multiple GHCJS package sets once GHCJS starts to have releases.

@ElvishJerricco let me know if you need help testing your prototype. I'm really looking forward to using GHCJS-8.2!

ping @FPtje @roelvandijk.
