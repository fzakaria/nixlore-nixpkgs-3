From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building (and packaging) Rumprun Unikernel
Date: Wed, 24 Feb 2016 21:09:36 +0000
Message-ID: <13432.c188453734@nixpkgs.nixlore.dev>
In-Reply-To: <13432@nixpkgs.nixlore.dev>
References: <13432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13432#issuecomment-188453734
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried doing this before, and its really not fun. BSD and the Rump build stuff has this /usr/src concept that really does not play will with Nix.
