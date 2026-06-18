From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptsetup: make systemd token modules discoverable
Date: Thu, 18 Jun 2026 12:25:45 +0000
Message-ID: <487497.rc3435733743@nixpkgs.nixlore.dev>
In-Reply-To: <487497.patch.274a1a9f7bae@nixpkgs.nixlore.dev>
References: <487497@nixpkgs.nixlore.dev> <487497.patch.274a1a9f7bae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487497#discussion_r3435733743
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260618122545.SQ6pNfIVAWB6qTHVbQI0p1_0j_bBB1urfPEbGEB_Sjk@z>

> diff --git a/pkgs/by-name/cr/cryptsetup/package.nix b/pkgs/by-name/cr/cryptsetup/package.nix

This should be systemdLibs and not systemd probably?
