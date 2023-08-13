From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libvirt: the default virtual network cannot be removed
Date: Sun, 13 Aug 2023 19:11:26 +0000
Message-ID: <73418.c1676439600@nixpkgs.nixlore.dev>
In-Reply-To: <73418@nixpkgs.nixlore.dev>
References: <73418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73418#issuecomment-1676439600
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rickykresslein Put whatever you want to be the default network in `/var/lib/libvirt/qemu/networks/autostart/default.xml`. If you want to copy the default “default network” from the libvirt pkg, it’s in `${pkgs.libvirt}/var/lib/libvirt/qemu/networks/autostart/default.xml`.
