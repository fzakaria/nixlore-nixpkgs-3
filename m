From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages_{,_latest,_testing}_hardened: enable 32-bit emulation
Date: Wed, 11 Mar 2020 17:13:53 +0000
Message-ID: <82006.c597757991@nixpkgs.nixlore.dev>
In-Reply-To: <82006@nixpkgs.nixlore.dev>
References: <82006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82006#issuecomment-597757991
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's worth noting that for ideal hardening you want to compile your own kernels anyway, to make maximum use of RANDSTRUCT and the like.
