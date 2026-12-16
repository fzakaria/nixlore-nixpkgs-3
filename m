From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/installer/cd-dvd/iso-image: Move config out of bash code
Date: Wed, 16 Dec 2026 18:31:42 +0000
Message-ID: <567389.c7781466530@nixpkgs.nixlore.dev>
In-Reply-To: <567389@nixpkgs.nixlore.dev>
References: <567389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567389#issuecomment-7781466530
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216183142.9O5zU0eOy9TB0mR1dTD_XdVPGUT1l5SUZn6DiRQB6T0@z>

(this is not a package, it's a nixos module for generating the installer ISOs)

---

The last one you linked is the big one that I've deployed on a real system, with all the changes needed to make this work. But to make the individual changes from it easier to digest, OK, and merge, I am making individual PRs for them. This is the first one, some initial cleanup of the module (as mention in the big PR):

> - Would like to rip some changes that cause rebuilds on other ISO targets out into an initial PR, then adjust this one so it's 0 rebuilds for all our existing installers.
>   - A first cleanup of some stuff: #567389

There should be no reason to consider the other PRs right now. They're messy and need more thinking & testing from my side - hence their draft statuses, and no maintainer pings or attempts to get them reviewed/merged.

But to answer your last question, if you *really* want to track them: No, those are all so far.
