From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS manual: docbook schema configuration uses missing path
Date: Mon, 17 Apr 2017 13:38:25 +0000
Message-ID: <24959.c294487076@nixpkgs.nixlore.dev>
In-Reply-To: <24959@nixpkgs.nixlore.dev>
References: <24959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24959#issuecomment-294487076
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the file `/run/current-system/sw/share/xml/docbook-5.0/rng/docbookxi.rnc`.

When I remove `pkgs.docbook5` from `environment.systemPackages` and `nixos-rebuild switch`, the directory `/run/current-system/sw/share/xml/docbook-5.0` disappears.

Is docbook5 in the list when you run `nixos-option environment.systemPackages | grep --color docbook5`?
