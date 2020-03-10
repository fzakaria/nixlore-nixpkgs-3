From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: electron-cash broken
Date: Tue, 10 Mar 2020 08:23:39 +0000
Message-ID: <82221.c596961078@nixpkgs.nixlore.dev>
In-Reply-To: <82221@nixpkgs.nixlore.dev>
References: <82221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82221#issuecomment-596961078
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, our packaging of Electrum (the app electron-cash is forked from) modifies the constraints:
- https://github.com/NixOS/nixpkgs/blob/922fd551a4d2556152e8988141cf6c5a5a832792/pkgs/applications/misc/electrum/default.nix#L93
- https://github.com/NixOS/nixpkgs/commit/99931d3bba6824d6f22b43a6a6da350825739fd9
