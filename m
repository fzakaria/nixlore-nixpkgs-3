From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Replace /usr/bin/env with env-friendly
Date: Tue, 19 Jan 2016 15:45:34 +0000
Message-ID: <12474.c172893100@nixpkgs.nixlore.dev>
In-Reply-To: <12474@nixpkgs.nixlore.dev>
References: <12474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12474#issuecomment-172893100
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin Making `/bin/sh` pluggable is a great idea, though! I was told (by a comment in nixpkgs, iirc) that many things in NixOS rely on `/bin/sh` being bash, so while I doubt I'd use that in production, it's probably worth assessing what breaks if we switch it to, say, dash, or even busybox ash.
