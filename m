From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Remove legacy cross, add aliases
Date: Sun, 01 Jul 2018 21:11:45 +0000
Message-ID: <42060.c401633447@nixpkgs.nixlore.dev>
In-Reply-To: <42060@nixpkgs.nixlore.dev>
References: <42060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42060#issuecomment-401633447
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GrahamcOfBorg build arm-frc-linux-gnueabi-gcc

I think the main thing is to make sure the new toolchains are close enough to what they are replacing. This could take a while & my main goal is to just have this stuff ready by August when master branches  off.

If anyone can look at the avrlibc stuff that would be helpful - have no idea why it fails.
