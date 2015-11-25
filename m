From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Blank screen after choosing NixOS on LiveCD
Date: Wed, 25 Nov 2015 11:28:46 +0000
Message-ID: <5829.c159577902@nixpkgs.nixlore.dev>
In-Reply-To: <5829@nixpkgs.nixlore.dev>
References: <5829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5829#issuecomment-159577902
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat `nomodeset` is set by default, though that [arch](https://wiki.archlinux.org/index.php/Kernel_mode_setting) page says

> For Nvidia Optimus dual-graphics system, you need to add all the three kernel parameters (i.e. "`nomodeset i915.modeset=0 nouveau.modeset=0`").
