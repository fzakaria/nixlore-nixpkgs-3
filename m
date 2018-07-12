From: "stefano-m" <stefano-m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VLC media player 2.2.8 Vulnerable to Arbitrary Code Execution (CVE-2018-11529)
Date: Thu, 12 Jul 2018 08:08:55 +0000
Message-ID: <43307.c404427351@nixpkgs.nixlore.dev>
In-Reply-To: <43307@nixpkgs.nixlore.dev>
References: <43307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43307#issuecomment-404427351
X-GitHub-Login: stefano-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the feedback.

FYI I tried a trivial overlay (i.e. update version number and sha256 signature) for vlc and sadly it did not build (don't have the logs now, but it complained it could not find `gcc-c99`). I think the VLC team changed (at least slightly) the way they build the software.

I am not aware of any patches for version 2.x so I'm afraid the only fix would be to update to 3.0.3.

Let me know if I can help further.
