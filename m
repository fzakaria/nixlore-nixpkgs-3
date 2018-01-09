From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbeaver: inits at 4.3.2
Date: Tue, 09 Jan 2018 00:52:47 +0000
Message-ID: <33633.c356144784@nixpkgs.nixlore.dev>
In-Reply-To: <33633@nixpkgs.nixlore.dev>
References: <33633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33633#issuecomment-356144784
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

*changes since initial push*

 * Removes an `assert` that came from eclipse derivation.
 * Fixes interpreter in a more portable way.
 * Uses facilities provided by nix instead of untarring manually.
