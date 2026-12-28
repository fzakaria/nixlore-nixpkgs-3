From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bottle Bug again: "winegstreamer: failed to create decodebin, are 64-bit GStreamer "base" plugins installed?" Seeing this error with Bottles when running a game
Date: Mon, 28 Dec 2026 15:14:00 +0000
Message-ID: <551802.c8154777711@nixpkgs.nixlore.dev>
In-Reply-To: <551802@nixpkgs.nixlore.dev>
References: <551802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/551802#issuecomment-8154777711
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The var is already exported in the fhsenv https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/build-fhsenv-bubblewrap/buildFHSEnv.nix#L136, so I wonder why manually setting it again fixes it. Which runner are you using and are you using the steam runtime?

Also I can't repro (I don't own the games mentioned and none of the games I tried had this issue), let me know if you know other affected games.
