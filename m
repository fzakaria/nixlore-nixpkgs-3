From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Systemd Upgrade Patches
Date: Wed, 09 Apr 2014 22:40:04 +0000
Message-ID: <1985.c40025351@nixpkgs.nixlore.dev>
In-Reply-To: <1985@nixpkgs.nixlore.dev>
References: <1985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1985#issuecomment-40025351
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a question whether to change the linuxHeaders used in stdenv (with this update), as IMO it makes testing much harder (stdenv bootstrapping is slow).
