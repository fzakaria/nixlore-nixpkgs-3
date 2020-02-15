From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: Fix for legacy fetch cargo
Date: Sat, 15 Feb 2020 00:58:43 +0000
Message-ID: <80153.c586535411@nixpkgs.nixlore.dev>
In-Reply-To: <80153@nixpkgs.nixlore.dev>
References: <80153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80153#issuecomment-586535411
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building a package with a custom hook on the legacy fetcher, a "well behaved" package on the legacy fetcher, and a package on the new fetcher, respectively.

@GrahamcOfBorg build spotifyd ripgrep hexdino
