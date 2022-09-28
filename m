From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VM tests should not depend on any specific VM technology
Date: Wed, 28 Sep 2022 10:42:29 +0000
Message-ID: <5241.c1260721556@nixpkgs.nixlore.dev>
In-Reply-To: <5241@nixpkgs.nixlore.dev>
References: <5241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5241#issuecomment-1260721556
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Successful developments in this area have been
 - HVF support through qemu (similar to KVM but a macOS host), progress: https://github.com/NixOS/nixpkgs/issues/108984; no significant changes to test framework
 - https://github.com/NixOS/nixpkgs/pull/126713
 - Test glue now uses modules; will help keep glue mess in check https://github.com/NixOS/nixpkgs/pull/191540

TBD
- https://github.com/NixOS/nix/pull/3600 (essential for container backend)
- #139788 (stalled; was not coordinated in advance, while 126713 was in progress)
- https://github.com/NixOS/nixpkgs/pull/193336
