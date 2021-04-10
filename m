From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS option boot.extraModprobeConfig not avaible in initrd
Date: Sat, 10 Apr 2021 13:47:55 +0000
Message-ID: <25456.c817139490@nixpkgs.nixlore.dev>
In-Reply-To: <25456@nixpkgs.nixlore.dev>
References: <25456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25456#issuecomment-817139490
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fwiw I've been using [this module](https://github.com/arcnmx/nixexprs/blob/master/modules/nixos/modprobe.nix) for a while to get around this, it appends the options set by it to initrd (unless explicitly excluded for situations like the firmware closure)
