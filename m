From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkmanager: tiny cleanups
Date: Fri, 20 May 2016 05:14:26 +0000
Message-ID: <15560.c220519003@nixpkgs.nixlore.dev>
In-Reply-To: <15560@nixpkgs.nixlore.dev>
References: <15560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15560#issuecomment-220519003
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My guess is that networkmanager will assume that unbound is available and probably fail in a very non-graceful manner. Updating PR.
