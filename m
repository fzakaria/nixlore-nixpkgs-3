From: "pjones" <pjones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plex: rewrite to use FHS userenv
Date: Sat, 02 Mar 2019 15:08:00 +0000
Message-ID: <56565.c468928633@nixpkgs.nixlore.dev>
In-Reply-To: <56565@nixpkgs.nixlore.dev>
References: <56565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56565#issuecomment-468928633
X-GitHub-Login: pjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is probably the way to go with Plex.  To use any of the Plex Pass features I had to create an Ubuntu VM.  I'd rather run it in a NixOS container and this looks like a move in the right direction.
