From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vagrant: 2.1.2 -> 2.2.0 + vagrant-libvirt: init at 2.2.0
Date: Wed, 07 Nov 2018 08:06:07 +0000
Message-ID: <49220.c436538064@nixpkgs.nixlore.dev>
In-Reply-To: <49220@nixpkgs.nixlore.dev>
References: <49220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49220#issuecomment-436538064
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49220&attempt_id=74c3f076-9539-4a2b-b084-c57bb628ada3)

Attempted: libvirt

The following builds were skipped because they don't evaluate on x86_64-linux: vagrant-libvirt

Partial log (click to expand)
```
these paths will be fetched (7.99 MiB download, 43.59 MiB unpacked):
  /nix/store/91nn4fgnryph9l3bjw0gvw6844rmfcqz-libvirt-4.7.0
  /nix/store/l0yz7h5b1dqppfkq53xhfs1djw1bzkls-dnsmasq-2.79
  /nix/store/mwiv9sxl2mpywk4w93f1dicbkky5lmg9-pm-utils-1.4.1
  /nix/store/s4s9y1m2abb4i18dcbzh4ra3rv73kd9n-zfs-user-0.7.11
copying path '/nix/store/l0yz7h5b1dqppfkq53xhfs1djw1bzkls-dnsmasq-2.79' from 'https://cache.nixos.org'...
copying path '/nix/store/mwiv9sxl2mpywk4w93f1dicbkky5lmg9-pm-utils-1.4.1' from 'https://cache.nixos.org'...
copying path '/nix/store/s4s9y1m2abb4i18dcbzh4ra3rv73kd9n-zfs-user-0.7.11' from 'https://cache.nixos.org'...
copying path '/nix/store/91nn4fgnryph9l3bjw0gvw6844rmfcqz-libvirt-4.7.0' from 'https://cache.nixos.org'...
/nix/store/91nn4fgnryph9l3bjw0gvw6844rmfcqz-libvirt-4.7.0
```
