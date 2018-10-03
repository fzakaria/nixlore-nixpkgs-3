From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix evaluation problems
Date: Wed, 03 Oct 2018 04:36:05 +0000
Message-ID: <47700.c426508978@nixpkgs.nixlore.dev>
In-Reply-To: <47700@nixpkgs.nixlore.dev>
References: <47700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47700#issuecomment-426508978
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47700&attempt_id=c2a73098-57da-4e3e-a849-6b60f06aa455)

Attempted: flpsed, roccat-tools, terraform-provider-libvirt, terraform-provider-ibm

Partial log (click to expand)
```
copying path '/nix/store/pijpsln7kafjx2bknlpnrnv6cff4n2pl-zfs-user-0.7.11' from 'https://cache.nixos.org'...
copying path '/nix/store/d8clll8nkkysjfjpp693cd7r1c8kpc5f-libGLU-combined' from 'https://cache.nixos.org'...
copying path '/nix/store/0drzzaaaxw3rr38aqfvr2pw67izfrn7v-libvirt-4.7.0' from 'https://cache.nixos.org'...
copying path '/nix/store/a6p8c6g2k2ximyypv9ys8gzfd4gz528s-fltk-1.3.4' from 'https://cache.nixos.org'...
copying path '/nix/store/yhmrh0hw4b1xz6gski8civs6rn5apraf-flpsed-0.7.3' from 'https://cache.nixos.org'...
copying path '/nix/store/6shzyqc29hl21bavjxvm0vq7145hw8rs-terraform-provider-libvirt-0.4-bin' from 'https://cache.nixos.org'...
/nix/store/yhmrh0hw4b1xz6gski8civs6rn5apraf-flpsed-0.7.3
/nix/store/z818vyqdycq8k55rpjsrm19c522r3jyh-roccat-tools-5.7.0
/nix/store/6shzyqc29hl21bavjxvm0vq7145hw8rs-terraform-provider-libvirt-0.4-bin
/nix/store/xpmp0022ja17qdq7wpf1r5hr8hi7v62i-terraform-provider-ibm-0.11.1-bin
```
