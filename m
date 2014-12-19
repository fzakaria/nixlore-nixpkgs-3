From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: make networking options configurable
Date: Fri, 19 Dec 2014 09:32:58 +0000
Message-ID: <5388.c67616392@nixpkgs.nixlore.dev>
In-Reply-To: <5388@nixpkgs.nixlore.dev>
References: <5388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5388#issuecomment-67616392
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why `virtualisation.qemuNetworkingOptions` instead of `virtualisation.qemu.networkingOptions`? There is a qemu namespace, use it.

Also it doesn't make sense to merge your own PR when the last comment was about 1 day ago honestly. If you are asking for review, don't be in a hurry.
