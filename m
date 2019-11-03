From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/60] glibc: 2.27 -> 2.30 WIP
Date: Sun, 03 Nov 2019 19:29:19 +0000
Message-ID: <66528.c549170144@nixpkgs.nixlore.dev>
In-Reply-To: <66528@nixpkgs.nixlore.dev>
References: <66528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66528#issuecomment-549170144
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I should note that aarch64 is a blocker;  I used our [community machine](https://github.com/nix-community/aarch64-build-box) for testing.  After we manage to fix at least basic bootstrap in there, I can bother other people to upload all these tarballs.  The other platforms (like 32-bit ARMs) are not that critical and could probably be left... to maintainers of those platforms.
