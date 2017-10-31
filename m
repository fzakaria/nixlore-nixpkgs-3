From: "pikajude" <pikajude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some packages still refer to the old npm2nix generated package set
Date: Tue, 31 Oct 2017 16:52:16 +0000
Message-ID: <31032.c340827540@nixpkgs.nixlore.dev>
In-Reply-To: <31032@nixpkgs.nixlore.dev>
References: <31032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31032#issuecomment-340827540
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I made that commit, ghcjs --interactive needed socket.io to run the REPL. If it doesn't now it can be removed. I'll test it out when I can.
