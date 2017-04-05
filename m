From: "bencoman" <bencoman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pharo-vm: Disable "pic" hardening
Date: Wed, 05 Apr 2017 13:15:09 +0000
Message-ID: <24595.c291857296@nixpkgs.nixlore.dev>
In-Reply-To: <24595@nixpkgs.nixlore.dev>
References: <24595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24595#issuecomment-291857296
X-GitHub-Login: bencoman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[GCC generating position independent code using EBX for doing a call without spilling/unspilling its value](http://forum.world.st/IMPORTANT-GCC-6-generates-position-independent-executables-by-default-on-Linux-td4935173.html).
