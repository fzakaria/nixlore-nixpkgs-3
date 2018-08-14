From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: macOS 10.14 Mojave
Date: Tue, 14 Aug 2018 22:19:42 +0000
Message-ID: <42719.c413034572@nixpkgs.nixlore.dev>
In-Reply-To: <42719@nixpkgs.nixlore.dev>
References: <42719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42719#issuecomment-413034572
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a 2 step process:

1. Once the changes from staging end up in master you can use nixpkgs without building everything on your own, since compatible binary caches will be available (I will consider this issue closed at that point)
2. A new stable nix version will need to be released, built using these changes only then will the official installer work (see https://github.com/NixOS/nix/issues/2244)

Until then you'll need to build your own installer tarball or bootstrap nix in some other way.
