From: "mogorman" <mogorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_rpi: add support for 64-bit Raspberry Pi 3
Date: Fri, 21 Sep 2018 19:19:56 +0000
Message-ID: <46653.c423644495@nixpkgs.nixlore.dev>
In-Reply-To: <46653@nixpkgs.nixlore.dev>
References: <46653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46653#issuecomment-423644495
X-GitHub-Login: mogorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lopsided98 thanks that booted for me. I did have a question if you know how to resolve. I am trying to get my clusterhat, clusterhat.com to show up. it uses the pi i2c hat logic to populate /proc/device-tree/hat 

when using the raspberry pi kernel i thought it would just show up but it did not. I tried enabling i2c as described in some of the guides ive found but no change to my proc tree. do you happen to know how to fix this?

information about hat definition https://github.com/raspberrypi/hats
