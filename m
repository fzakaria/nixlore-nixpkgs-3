From: "nixy" <nixy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild does not have documented verbosity options.
Date: Tue, 03 Apr 2018 02:28:06 +0000
Message-ID: <38355.c378107937@nixpkgs.nixlore.dev>
In-Reply-To: <38355@nixpkgs.nixlore.dev>
References: <38355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38355#issuecomment-378107937
X-GitHub-Login: nixy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The manual page is a bit vague on this, but you don't pass the "level" of verbosity as an option. You specify -v x times, where x is the level of verbosity.

So for "talkative" (level 2), you would want to do nixos-rebuild -vv

IMO This could definitely be clearer in the documentation. Examples would help a lot here.
