From: "OulipianSummer" <OulipianSummer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/river: init; nixos/river-classic: river -> river-classic
Date: Sun, 27 Dec 2026 18:48:21 +0000
Message-ID: <602184.r6523097165@nixpkgs.nixlore.dev>
In-Reply-To: <602184@nixpkgs.nixlore.dev>
References: <602184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602184#pullrequestreview-6523097165
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Good initial effort, and nice work. I think this goes a long way towards standardizing the new river experience. I've requested some small changes, namely in maintainer lists and error handling. I think nix throwing an error when no default window manager is provided is a non-negotiable feature for the first iteration of this since people aren't accustomed to river's unique way of thinking about Wayland.
