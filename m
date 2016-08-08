From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vagrant: use libarchive lib from Nix
Date: Mon, 08 Aug 2016 18:58:21 +0000
Message-ID: <17597.c238340850@nixpkgs.nixlore.dev>
In-Reply-To: <17597@nixpkgs.nixlore.dev>
References: <17597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17597#issuecomment-238340850
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks good for now, but eventually we should move to building the Gem project instead of just using the .deb file.
