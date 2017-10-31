From: "pikajude" <pikajude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some packages still refer to the old npm2nix generated package set
Date: Tue, 31 Oct 2017 19:21:36 +0000
Message-ID: <31032.c340878769@nixpkgs.nixlore.dev>
In-Reply-To: <31032@nixpkgs.nixlore.dev>
References: <31032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31032#issuecomment-340878769
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It still needs socket.io to run a browser session, which IIRC I've found useful in the past. The way I added socket.io to ghcjs environments is a complete mess and needs to be improved, though. What's the right way to include node packages?
