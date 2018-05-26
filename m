From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: make daemons run as non-root
Date: Sat, 26 May 2018 13:52:21 +0000
Message-ID: <41092.c392262959@nixpkgs.nixlore.dev>
In-Reply-To: <41092@nixpkgs.nixlore.dev>
References: <41092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41092#issuecomment-392262959
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

similar: `libvirtd` currently runs `qemu` as root, see #37281
