From: "mitchty" <mitchty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Munge is buildable/usable on OS X/most unices
Date: Mon, 23 Nov 2015 01:47:41 +0000
Message-ID: <11210.c158827546@nixpkgs.nixlore.dev>
In-Reply-To: <11210@nixpkgs.nixlore.dev>
References: <11210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11210#issuecomment-158827546
X-GitHub-Login: mitchty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure here appears related to installing systemd service unit files which this shouldn't have changed, the upstream tarball is the same. I'll need to break out the nixos laptop to debug that but am betting this is present in the current version.

https://travis-ci.org/NixOS/nixpkgs/builds/92630719#L966
