From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sable-desktop: init at 26.12.3
Date: Sat, 31 Oct 2026 20:57:24 +0000
Message-ID: <573087.c6549037250@nixpkgs.nixlore.dev>
In-Reply-To: <573087@nixpkgs.nixlore.dev>
References: <573087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573087#issuecomment-6549037250
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261031205724.8VRROS-RBiZbXRPzbjOaz8cazHbtB0XYRthAI1fZKfE@z>

> I love how they keep revamping the way the application is built every other patch release (it feels like). 2.2.2 -> 2.2.3 removes the Tauri build for desktop, and fully migrates to Electron (for desktop only, the Tauri source is still there for other platforms). I made a draft for this package [here](https://git.bartoostveen.nl/bart/nix-packages/src/commit/de49906ed8bffa99c3d53f56ff6ef7ecfd924614/pkgs/sable-next-desktop/package.nix). Note it depends on Electron 45, which does not have a source build or binary package in nixpkgs yet. It still needs work as `desktop-file-utils` does not get included in the final wrapped package yet, which is a problem, since the deep linking functionality depends on that, and the build does not run tests yet.

Very unstable 'stable release' I see lmao
