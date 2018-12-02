From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/luksroot: Check whether the device already exists
Date: Sun, 02 Dec 2018 17:14:17 +0000
Message-ID: <50281.c443523804@nixpkgs.nixlore.dev>
In-Reply-To: <50281@nixpkgs.nixlore.dev>
References: <50281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50281#issuecomment-443523804
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would help to add `boot.trace` to the kernel `boot.kernelParams` to see what code it executes.
