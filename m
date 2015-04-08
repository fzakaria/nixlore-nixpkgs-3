From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages: point to latests longterm kernel 3.18
Date: Wed, 08 Apr 2015 11:54:49 +0000
Message-ID: <6858.c90890498@nixpkgs.nixlore.dev>
In-Reply-To: <6858@nixpkgs.nixlore.dev>
References: <6858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6858#issuecomment-90890498
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ouch, I've run into this problem several times from Monday! For those affected I recommend using `boot.debug1devices` and running `btrfs check`, I was forced to make and boot a LiveUSB to fix this until I found out the other way. Can we perhaps apply https://git.kernel.org/cgit/linux/kernel/git/torvalds/linux.git/commit/?id=9c4f61f01d269815bb7c37be3ede59c5587747c6 to the latest kernel while point release is on way?
