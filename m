From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] LLVM plugin for ld.gold support
Date: Sun, 18 Aug 2013 19:41:02 +0000
Message-ID: <840.c22837524@nixpkgs.nixlore.dev>
In-Reply-To: <840@nixpkgs.nixlore.dev>
References: <840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/840#issuecomment-22837524
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran some preliminary build test of this on x-updates. Pushed now 8bc805a.

It's good this doesn't make LLVM retain a dependency to binutils_gold. In stdenv-updates the default binutils support gold 6b78544, but I suppose it will be some time before we merge stdenv-updates.
