From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bold: 0.2.0 -> 0.2.0-unstable-2025-07-22
Date: Fri, 18 Dec 2026 19:45:38 +0000
Message-ID: <604323.r6416933019@nixpkgs.nixlore.dev>
In-Reply-To: <604323@nixpkgs.nixlore.dev>
References: <604323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604323#pullrequestreview-6416933019
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this mostly looks solid, thanks! a few comments about the patching here but otherwise i think this should be fine.

if you could upstream these patches to the upstream repository, that'd be great, though of course you're under no obligation to do that.

aside: you may at some point want to consider the `zig.fetchDeps` mechanism, fwict it's a bit nicer than the zon2nix stuff.
