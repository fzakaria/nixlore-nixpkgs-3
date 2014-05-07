From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libc: set the 'zonedir' from tzdata package
Date: Wed, 07 May 2014 11:49:17 +0000
Message-ID: <2447.c42417436@nixpkgs.nixlore.dev>
In-Reply-To: <2447@nixpkgs.nixlore.dev>
References: <2447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2447#issuecomment-42417436
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Creating a symlink like /var/nix/zoneinfo doesn't seem easier than setting $TZDIR to /usr/share/zoneinfo on those systems. The latter is something we could even do from Nix's profile.sh.
