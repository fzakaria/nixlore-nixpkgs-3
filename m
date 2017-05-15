From: "aptlin" <aptlin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] spacy: added Explosion AI spaCy, thinc and related tools
Date: Mon, 15 May 2017 10:18:47 +0000
Message-ID: <25791.c301435257@nixpkgs.nixlore.dev>
In-Reply-To: <25791@nixpkgs.nixlore.dev>
References: <25791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25791#issuecomment-301435257
X-GitHub-Login: aptlin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh, thank you very much for your review!

 I have made requested changes and cleaned up the code, removing whitespace trimming in python-packages.nix.

 With regards to murmurhash, cython is a build dependency, as you can see [here](https://github.com/explosion/murmurhash/blob/master/requirements.txt).
