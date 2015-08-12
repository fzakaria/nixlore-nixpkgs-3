From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't build nvidiaLegacy340 on unstable release.
Date: Wed, 12 Aug 2015 14:22:32 +0000
Message-ID: <9218.c130320211@nixpkgs.nixlore.dev>
In-Reply-To: <9218@nixpkgs.nixlore.dev>
References: <9218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9218#issuecomment-130320211
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks like a kernel version mismatch, i.e. a version this driver doesn't count on.
