From: "vrthra" <vrthra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] librsvg: 2.40.9 -> 2.40.16 (WIP)
Date: Wed, 06 Jul 2016 18:50:50 +0000
Message-ID: <16735.c230868602@nixpkgs.nixlore.dev>
In-Reply-To: <16735@nixpkgs.nixlore.dev>
References: <16735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16735#issuecomment-230868602
X-GitHub-Login: vrthra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RamKromberg I was actually moving in the direction you suggested, with defaulting on the newer version. I pushed the two commits early so that I could pull from a different system where I was running the `nox review`. But if this gets merged, I plan to move each dependents to the new version one at a time -- there are some 168 .nix files that contain a reference to librsvg.
