From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [19.03] signal-desktop: 1.25.1 -> 1.25.3 (backport)
Date: Wed, 03 Jul 2019 10:50:08 +0000
Message-ID: <63828.c508043330@nixpkgs.nixlore.dev>
In-Reply-To: <63828@nixpkgs.nixlore.dev>
References: <63828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63828#issuecomment-508043330
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GrahamcOfBorg test signal-desktop

This should succeed now :)
1.25.2 was indeed affected by the blue screen bug on `19.03` (but not on `nixos-unstable`):
https://github.com/signalapp/Signal-Desktop/releases/tag/v1.25.3:
> This release fixes an issue that prevented Signal Desktop from starting up for some users on Ubuntu 19.04 who felt slightly nostalgic about seeing a frozen blue screen for the first time in years.
