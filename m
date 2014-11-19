From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing /run/opengl-driver/lib/dri/vboxvideo_dri.so
Date: Wed, 19 Nov 2014 22:52:29 +0000
Message-ID: <5051.c63729860@nixpkgs.nixlore.dev>
In-Reply-To: <5051@nixpkgs.nixlore.dev>
References: <5051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5051#issuecomment-63729860
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But it's a regression or it was never been the case?

On Wed, Nov 19, 2014 at 11:32 PM, Vladimír Čunát notifications@github.com
wrote:

> The mechanism: when you put "virtualbox" in your drivers,
> kernelPackages.virtualboxGuestAdditions should get symlinked into your
> /run/opengl-driver/ (among others).
>
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/5051#issuecomment-63726949.

##

  `_|_
 -/   \/ NixOS <http://nixos.org>
 /\_ _/- Linux
    |`
