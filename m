From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Implement NixOS container networking with networkd
Date: Mon, 01 Feb 2021 11:08:20 +0000
Message-ID: <69414.c770775192@nixpkgs.nixlore.dev>
In-Reply-To: <69414@nixpkgs.nixlore.dev>
References: <69414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69414#issuecomment-770775192
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A quick&dirty writeup on how to use nspawn units with for nixos-containers can be found in https://gist.github.com/Ma27/ecb59ade6e3241cd393e717ff6a6feb5. Please note that this won't work with `nixos-container` then.

In fact, I procrastinated this far too long because of other duties, but - interesting coincidence btw :D - I resumed my work last week. The problem is that nixos-containers in the current state don't really work well with `networkd`, so I'm afraid that it may take a while until I can provide some usable things.
