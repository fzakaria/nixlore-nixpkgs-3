From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add vimus
Date: Sun, 23 Nov 2014 21:57:18 +0000
Message-ID: <5068.c64136783@nixpkgs.nixlore.dev>
In-Reply-To: <5068@nixpkgs.nixlore.dev>
References: <5068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5068#issuecomment-64136783
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The library component of vimus is for internal consumption only.

I'm not familiar with the internals of cabal2nix, but perhaps it could be patched to
take exposed: False into account.
