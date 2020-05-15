From: "roedals" <roedals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-env --install fails on installer ISO
Date: Fri, 15 May 2020 06:01:06 +0000
Message-ID: <87818.c629045343@nixpkgs.nixlore.dev>
In-Reply-To: <87818@nixpkgs.nixlore.dev>
References: <87818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87818#issuecomment-629045343
X-GitHub-Login: roedals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe I've had this issue before (specifically, the "unit nix-store.mount is masked" part). Rebooting sometimes helps. This can occur on normal installations as well, and not just the live iso.
