From: "BBArikL" <BBArikL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Error when printing to canon printer
Date: Tue, 14 Jan 2025 01:31:29 +0000
Message-ID: <44330.c2588569908@nixpkgs.nixlore.dev>
In-Reply-To: <44330@nixpkgs.nixlore.dev>
References: <44330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44330#issuecomment-2588569908
X-GitHub-Login: BBArikL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding a comment here to bump this issue! Seems like not all FHS paths are covered (even weirder that sometimes it gets past that error, I could not get it it past it). My configuration is similar to eric, but without avahi (my printer is connected by usb) and without gutenprint. I would also be happy to test any PR.
OS: Nixos 24.11 stable
Printer: Canon MF210
