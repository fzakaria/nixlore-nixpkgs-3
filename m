From: "aristidb" <aristidb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boot.tmpSize option to adjust tmpfs size at /tmp
Date: Sat, 25 Oct 2014 14:30:10 +0000
Message-ID: <4593.c60484628@nixpkgs.nixlore.dev>
In-Reply-To: <4593@nixpkgs.nixlore.dev>
References: <4593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4593#issuecomment-60484628
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll close this, because just adding a fileSystems."/tmp" really can't be considered more complex, and the current implementation mounts too late.

Also, /tmp on tmpfs is not a particularly good idea with NixOS, as builds are on /tmp by default.
