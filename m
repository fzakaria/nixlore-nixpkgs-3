From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia proprietary legacy driver 304 fails to compile
Date: Wed, 03 Jan 2018 20:36:05 +0000
Message-ID: <33395.c355120017@nixpkgs.nixlore.dev>
In-Reply-To: <33395@nixpkgs.nixlore.dev>
References: <33395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33395#issuecomment-355120017
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not about the driver proper but the settings app `linuxPackages.nvidia_x11_legacy304.settings`.  I've seen the problem appear with some minor update of 304, assuming it's a mistake in upstream tarball, but I don't really know.  Unstable/master is affected the same way.
