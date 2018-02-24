From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] [WIP] pkgs: pulseaudio -> pressureaudio; nixos: override when running a daemon
Date: Sat, 24 Feb 2018 11:31:32 +0000
Message-ID: <35374.c368222119@nixpkgs.nixlore.dev>
In-Reply-To: <35374@nixpkgs.nixlore.dev>
References: <35374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35374#issuecomment-368222119
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That was discussed at length in #31263. I'm not aware of any counterarguments to my arguments there.

In short: most things have to be fixed anyway. Things that can't be fixed can be hacked around with simple ld hacks like always appending some static paths to the end of LD_LIBRARY_PATH in ld itself or adding them to /etc/ld-nix.so.cache.
