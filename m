From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gdm: Fix pulseaudio tmpfiles structure
Date: Wed, 26 Feb 2020 15:43:21 +0000
Message-ID: <80274.c591492630@nixpkgs.nixlore.dev>
In-Reply-To: <80274@nixpkgs.nixlore.dev>
References: <80274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80274#issuecomment-591492630
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting the following on today's switch to unstable, probably related?

```
Failed to open directory 'pulse': Not a directory
symlink(/nix/store/df6p9q81pjrv73ijq7yzvprmp2xpiggi-default.pa, /run/gdm/.config/pulse/default.pa) failed: Not a directory
warning: error(s) occurred while switching to the new configuration```
