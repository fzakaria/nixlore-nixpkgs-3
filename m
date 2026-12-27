From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] snappymail: 2.38.2 -> 3.1.4
Date: Sun, 27 Dec 2026 13:52:32 +0000
Message-ID: <608057.c8121926060@nixpkgs.nixlore.dev>
In-Reply-To: <608057@nixpkgs.nixlore.dev>
References: <608057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608057#issuecomment-8121926060
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The exact breaking changes aren't listed (possibly apart from new minimum PHP version?), but a whole bunch of important security fixes are listed: https://github.com/the-djmaze/snappymail/releases#release-v3.0.0

It's probably not a good idea to keep 2.38.2 on stable
