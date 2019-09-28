From: "tkerber" <tkerber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_rpi1: fix Raspberry Pi Zero device tree file name
Date: Sat, 28 Sep 2019 22:24:04 +0000
Message-ID: <69917.c536229963@nixpkgs.nixlore.dev>
In-Reply-To: <69917@nixpkgs.nixlore.dev>
References: <69917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69917#issuecomment-536229963
X-GitHub-Login: tkerber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, of course. Didn't show up in testing due to it only affecting `armv6l` builds, which weren't tested. I *did* enouter the same issue in `device-tree-rpi`, but missed it here. Thanks!
