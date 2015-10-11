From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Steam: use native NixOS libraries instead of Steam Runtime
Date: Sun, 11 Oct 2015 16:23:27 +0000
Message-ID: <8299.c147215837@nixpkgs.nixlore.dev>
In-Reply-To: <8299@nixpkgs.nixlore.dev>
References: <8299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8299#issuecomment-147215837
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yochai I've tried typing Russian in a chat room, it works. Can you try adding `corefonts` to the `targetPkgs` list in `pkgs/games/steam/chrootenv.nix` and test? I can't paste anything into the chat box, so I can't test Hebrew unfortunately.
