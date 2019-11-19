From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5{9,11,12}: better pulseaudio 13 fix, unbreak qt59
Date: Tue, 19 Nov 2019 17:57:46 +0000
Message-ID: <73773.c555630156@nixpkgs.nixlore.dev>
In-Reply-To: <73773@nixpkgs.nixlore.dev>
References: <73773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73773#issuecomment-555630156
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry about that, actually fixed now.  Doh.

Yes the hashes for 511 and 59 patches are the same, at least that's what I'm observing.
Somewhat surprising since they're different commits but likely `fetchpatch` (as used here with features like adding prefix and such) prunes that out.  Neat!
