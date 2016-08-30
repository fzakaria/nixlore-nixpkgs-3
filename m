From: "PierreR" <PierreR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell: "unable to decommit memory: Invalid argument"
Date: Tue, 30 Aug 2016 17:11:37 +0000
Message-ID: <18118.c243510652@nixpkgs.nixlore.dev>
In-Reply-To: <18118@nixpkgs.nixlore.dev>
References: <18118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18118#issuecomment-243510652
X-GitHub-Login: PierreR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is some information about this issue to grab from [the IRC channel.](https://botbot.me/freenode/nixos/)

Apparently the problem is not related to Haskell but to the version of `glibc` which is fairly recent for the default nixos kernel. So if you upgrade the kernel the error should disappear.

I haven't tested or try to upgrade the kernel but instead was hoping the issue would disappear with some recent nix-channel updates (the unstable channel). But so far it hasn't.  I still hope for a fix to come up in a near future.
