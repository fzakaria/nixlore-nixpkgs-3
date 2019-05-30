From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/malloc: apply allocator settings to systemd units
Date: Thu, 30 May 2019 23:04:53 +0000
Message-ID: <62238.c497516281@nixpkgs.nixlore.dev>
In-Reply-To: <62238@nixpkgs.nixlore.dev>
References: <62238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62238#issuecomment-497516281
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That variant was mentioned in https://github.com/NixOS/nixpkgs/pull/59955#issuecomment-486000039
I think your example shows that ld-nix.so.preload in fact is more robust, perhaps it'd be better to use that approach instead.
