From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4 support
Date: Wed, 16 Sep 2020 03:41:30 +0000
Message-ID: <63720.c693151100@nixpkgs.nixlore.dev>
In-Reply-To: <63720@nixpkgs.nixlore.dev>
References: <63720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63720#issuecomment-693151100
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@numinit you can change the channel of the raspberry pi image you already have, or from one coming from unstable.

What differs is that the stable channels don't *produce* images, since they are best-effort images, and not officially supported. This is because the Raspberry Pi 4B image is only temporary, until mainline supports the Raspberry Pi 4B enough to allow the user to change it to the Raspberry Pi Foundation's kernel if they so desire. Turns out it's temporary for a longer time than initially expected :).

For what it's worth, the same happened for 20.03.
