From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefoxWrapper cannot download install_flash_player_11_linux.i386.tar.gz from any mirror
Date: Wed, 10 Dec 2014 09:31:40 +0000
Message-ID: <5275.c66425072@nixpkgs.nixlore.dev>
In-Reply-To: <5275@nixpkgs.nixlore.dev>
References: <5275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5275#issuecomment-66425072
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is OK on the 14.04 branch, but the channel won't update due to firefox failing to link on i686 http://hydra.nixos.org/job/nixos/release-14.04/nixos.tests.firefox.i686-linux.

Using `nixos-14.04-small` channel is a possible work around ATM.
