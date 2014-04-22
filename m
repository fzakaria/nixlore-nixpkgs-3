From: "madjar" <madjar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: changed $SHELL to /bin/sh
Date: Tue, 22 Apr 2014 08:51:51 +0000
Message-ID: <2312.c41017122@nixpkgs.nixlore.dev>
In-Reply-To: <2312@nixpkgs.nixlore.dev>
References: <2312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2312#issuecomment-41017122
X-GitHub-Login: madjar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra Actually, your fix doesn't work, because nixos-rebuild is now executed directly from the new nixpkgs tree : @shell@ is not set.
