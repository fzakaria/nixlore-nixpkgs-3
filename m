From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [WIP] Recursive debian packages
Date: Tue, 16 Apr 2019 08:30:16 +0000
Message-ID: <58777.c483564021@nixpkgs.nixlore.dev>
In-Reply-To: <58777@nixpkgs.nixlore.dev>
References: <58777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58777#issuecomment-483564021
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So from what I see, the `ncurses` package is _in the `/tmp/nix-build-debian-build-debian-8.11-jessie-amd64.drv-1/disk-image.qcow2`, but the install process of `multitail` does not find it.

I'm pinging someone now because I really don't know how to debug this: @tomberek @rbvermaa @abbradar
