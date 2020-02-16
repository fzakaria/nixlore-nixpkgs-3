From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flashrom: switch to Meson build and update deps
Date: Sun, 16 Feb 2020 20:15:40 +0000
Message-ID: <80293.c586747810@nixpkgs.nixlore.dev>
In-Reply-To: <80293@nixpkgs.nixlore.dev>
References: <80293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80293#issuecomment-586747810
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, didn't realize I was beaten by the bot; strange it was merged days ago considering the release was only tagged and announced today.

Removed the pointless `enableParallelBuilding` line; let's see if it builds on AArch64 now, though I doubt it:

@GrahamcOfBorg build flashrom
