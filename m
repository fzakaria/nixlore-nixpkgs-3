From: "vpayno" <vpayno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.qc71_laptop: install module through modules_install
Date: Sun, 15 Nov 2026 02:34:48 +0000
Message-ID: <588440.c6888011208@nixpkgs.nixlore.dev>
In-Reply-To: <588440@nixpkgs.nixlore.dev>
References: <588440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588440#issuecomment-6888011208
X-GitHub-Login: vpayno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261115023448.1k_CZ6TNr5aqnes_d1MBeX7usEHYihXhAFNL3hrarg8@z>

The module also fails on the `master` branch for `linuxPackages_6_1.qc71_laptop`.

It last succeeded for `6.1.190`: https://hydra.nixos.org/build/353090391

Upstream hasn't been updated since January, 7 2025: https://github.com/pobrn/qc71_laptop/
