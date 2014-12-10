From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefoxWrapper cannot download install_flash_player_11_linux.i386.tar.gz from any mirror
Date: Wed, 10 Dec 2014 11:03:26 +0000
Message-ID: <5275.c66436071@nixpkgs.nixlore.dev>
In-Reply-To: <5275@nixpkgs.nixlore.dev>
References: <5275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5275#issuecomment-66436071
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think PR will help. The flash problem is fixed in the git release-14.04 branch. It's only that the channel is prevented from being updated to newer revisions (due to reasons unrelated to flash).
