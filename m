From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: fix linux containers (systemd-nspawn, lxc, lxc-libvirt)
Date: Mon, 24 Mar 2014 00:40:30 +0000
Message-ID: <2008.c38403581@nixpkgs.nixlore.dev>
In-Reply-To: <2008@nixpkgs.nixlore.dev>
References: <2008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2008#issuecomment-38403581
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TODO for the future:
- Build container root filesystem tarball (that works with systemd-nspawn, libvirt-lxc, lxc) with hydra
- Write tests
- User namespaces support
