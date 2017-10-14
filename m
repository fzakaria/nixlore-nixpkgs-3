From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/luksroot.nix: fallback to interactive password entry when no keyfile found
Date: Sat, 14 Oct 2017 17:34:44 +0000
Message-ID: <30416.c336650966@nixpkgs.nixlore.dev>
In-Reply-To: <30416@nixpkgs.nixlore.dev>
References: <30416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30416#issuecomment-336650966
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice, that was something I wanted for my Fileserver.

The only issue I see is, that I can imagine use cases where I want to unlock a device at boot if a keyfile is available, but still continue booting when it is missing. I'm not sure if this is possible at the moment with luksroot but I have this issue with the filesystems.*.encrypted module atm so it would be nice if that'd (still) work.
