From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: busybox installs all applets as symlinks by default
Date: Sun, 01 Nov 2015 00:19:18 +0000
Message-ID: <10716.c152782874@nixpkgs.nixlore.dev>
In-Reply-To: <10716@nixpkgs.nixlore.dev>
References: <10716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10716#issuecomment-152782874
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see. I got you wrong. Setting busybox to lower priority by default might be a solution. ATM I'm not completely certain whether `systemPackages` do support priorities, but `nix-env` certainly does (and even fails by default if there's a same-priority collision).
