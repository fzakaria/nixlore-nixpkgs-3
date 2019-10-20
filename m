From: "chessai" <chessai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arrayfire: add
Date: Sun, 20 Oct 2019 01:38:18 +0000
Message-ID: <71413.c544211886@nixpkgs.nixlore.dev>
In-Reply-To: <71413@nixpkgs.nixlore.dev>
References: <71413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71413#issuecomment-544211886
X-GitHub-Login: chessai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not sure why the first CI failure occurred. i just ran

`nix-build -A arrayfire --arg config '{ allowUnfree = true; }' --arg overlays '[]'` and it found pkgs.mesa_noglu just fine.
