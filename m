From: "duckfullstop" <duckfullstop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma-desktop/latte-dock Error loading OMI file
Date: Wed, 15 Apr 2020 00:28:50 +0000
Message-ID: <80653.c613747767@nixpkgs.nixlore.dev>
In-Reply-To: <80653@nixpkgs.nixlore.dev>
References: <80653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80653#issuecomment-613747767
X-GitHub-Login: duckfullstop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't appear to have been fixed by any codebase changes; I've been stuck with an identically broken installation for the past few weeks on nixos-unstable. Interestingly, however, running ``--replace`` does not fix my installation, so I'm not 100% sure this is the exact same bug, but it seems a strange coincidence considering ye ol' google provides literally only this issue when searching for an appletItem error.

Are you sure you didn't do something external to a `switch --upgrade` to fix this?
