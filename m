From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel-headers: 4.15 -> 4.18.3
Date: Thu, 30 Aug 2018 12:32:45 +0000
Message-ID: <45337.c417302715@nixpkgs.nixlore.dev>
In-Reply-To: <45337@nixpkgs.nixlore.dev>
References: <45337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45337#issuecomment-417302715
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~There's something very wrong about our `linuxHeaders` derivation.  Tools for the build aren't in binary cache (not even on the nixos-unstable channel), and you need to start from gcc.~
