From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Various: Add support for raspberry pi 4.
Date: Sun, 15 Sep 2019 02:50:27 +0000
Message-ID: <68265.c531529676@nixpkgs.nixlore.dev>
In-Reply-To: <68265@nixpkgs.nixlore.dev>
References: <68265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68265#issuecomment-531529676
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, just verified, it boots fine.

Do you have X11 running? if so, what else did you need to do? I'm trying to use modesetting / vc4, but can't seem to have drm and vc4 working. I tried a couple things, searched around online about whether the raspberry pi foundation fork should work (it should), but haven't found clues yet. (Though, to be fair, I stopped mostly as I was frustrated by the slowness of the SD card.)
