From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix is broken when gvfs is used
Date: Wed, 28 Dec 2016 12:49:01 +0000
Message-ID: <21459.c269472773@nixpkgs.nixlore.dev>
In-Reply-To: <21459@nixpkgs.nixlore.dev>
References: <21459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21459#issuecomment-269472773
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've resigned to restarting the nix-daemon when this happens (EDIT: that is the "failed to make fs private" thing, not gvfs specifically).
