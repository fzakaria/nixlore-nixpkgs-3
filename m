From: "badmutex" <badmutex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add Gromacs
Date: Fri, 23 Nov 2012 14:41:09 +0000
Message-ID: <193.c10661201@nixpkgs.nixlore.dev>
In-Reply-To: <193@nixpkgs.nixlore.dev>
References: <193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193#issuecomment-10661201
X-GitHub-Login: badmutex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've made the changes you suggested:
- Renamed 4.5.5.nix to default.nix
- Fixed urls
- Mark gromacsDouble as lowPrio
- Inlined metadata
- Indent using 2 spaces

One note: I wasn't able to find references to `lowPrio` in either the Nix Users Guide or Nixpkgs Manual,  so I searched `all-packages.nix` for usage examples.
