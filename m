From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hardware.deviceTree: new module
Date: Tue, 30 Apr 2019 13:26:40 +0000
Message-ID: <60422.c487951462@nixpkgs.nixlore.dev>
In-Reply-To: <60422@nixpkgs.nixlore.dev>
References: <60422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60422#issuecomment-487951462
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mixing raspberry pi foundation device trees with mainline kernels may not work. I am not 100% sure though. From what I understand, while they describe the same hardware, the way they are described in the targeted Linux kernel versions is different.

I know that, at least with a dtbo, there were changes required for it to begin kind of working (it failed due to what I assume were other issues to check).
