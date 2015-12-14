From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add Wayland Support
Date: Mon, 14 Dec 2015 19:43:21 +0000
Message-ID: <5071.c164538526@nixpkgs.nixlore.dev>
In-Reply-To: <5071@nixpkgs.nixlore.dev>
References: <5071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5071#issuecomment-164538526
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see, at least superficially.

All modules can read all nixos options, I believe, so wayland stuff can start by reading those that make sense in both worlds. We could think of a better structure/names for the options in the meantime. There's a good infrastructure for option renaming at least.

Compiling with wayland support should become the default in nixpkgs, so we can share (most) binaries. We do so already for gtk3 at least (upstream doesn't even support building without wayland IIRC). Feel free to improve the situation.
