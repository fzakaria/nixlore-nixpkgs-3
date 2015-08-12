From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't build nvidiaLegacy340 on unstable release.
Date: Wed, 12 Aug 2015 15:16:57 +0000
Message-ID: <9218.c130339413@nixpkgs.nixlore.dev>
In-Reply-To: <9218@nixpkgs.nixlore.dev>
References: <9218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9218#issuecomment-130339413
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It occurs to me that the change might've been backported to (some) stable branches. That would be why this used to build with 3.18 (which I tested myself a few weeks ago) and doesn't anymore.
