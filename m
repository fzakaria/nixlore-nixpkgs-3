From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release-lib.nix: initialize pkgs for the currentSystem
Date: Fri, 25 Oct 2019 12:25:36 +0000
Message-ID: <71791.c546333041@nixpkgs.nixlore.dev>
In-Reply-To: <71791@nixpkgs.nixlore.dev>
References: <71791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71791#issuecomment-546333041
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh thanks for pointing out the work around of passing `system` via `nixpkgsArgs`.

That solves my problem and it doesn't introduce any impurities that @edolstra pointed out. So closing this.
