From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plex: use buildFHSUserEnv
Date: Mon, 08 Oct 2018 04:57:59 +0000
Message-ID: <38767.c427722074@nixpkgs.nixlore.dev>
In-Reply-To: <38767@nixpkgs.nixlore.dev>
References: <38767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38767#issuecomment-427722074
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just been flipping back and forth between `channels/nixos-unstable` and [`colemickens/nixpkgs@plex`](https://github.com/colemickens/nixpkgs/tree/plex)  and Plex doesn't seem to miss a beat. I reloaded Firefox once but otherwise it just all seemed to work fine.

Note, I can't speak to every permutation. I've been running this module for a while. It's possible that a big version jump for older users might have different behaviors. But as far as I can tell, and from what I remember when I started using this PR... it's fine.

I confirmed by checking `systemctl cat plex` when flipping back and forth to ensure it was a different systemd unit (hence with and without the module rewrite).
