From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs manual: fix link to go2nix
Date: Mon, 25 Apr 2016 08:00:02 +0000
Message-ID: <14904.c214195812@nixpkgs.nixlore.dev>
In-Reply-To: <14904@nixpkgs.nixlore.dev>
References: <14904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14904#issuecomment-214195812
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new one is also only a PoC without any docs. Looking at my current pace of doing stuff in my spare time, it will take me at leasts few weeks to do something usable from it.
I'm trying to rework it and move all package dependencies to separate json file that can be easily updated and reused across all Go apps from `go-packages.nix` - https://github.com/kamilchm/nixpkgs/commit/45278eebdd86eb4093780850d96d635c6bbe752a
