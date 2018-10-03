From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix evaluation problems
Date: Wed, 03 Oct 2018 04:36:43 +0000
Message-ID: <47700.c426509053@nixpkgs.nixlore.dev>
In-Reply-To: <47700@nixpkgs.nixlore.dev>
References: <47700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47700#issuecomment-426509053
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47700&attempt_id=3340b585-389f-43c1-9e37-02b88806ee83)

Attempted: flpsed, roccat-tools, terraform-provider-libvirt, terraform-provider-ibm

Partial log (click to expand)
```
copying path '/nix/store/4w3qn245fg0nd6anjq4z0iyg71iajdw3-parted-3.2' from 'https://cache.nixos.org'...
copying path '/nix/store/hnj58bi1938grkwqcb7nlc110kjkmkzg-yajl-2.1.0' from 'https://cache.nixos.org'...
copying path '/nix/store/3x5bp25m6dcja8bayflv8q7szl32a25d-zfs-user-0.7.11-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/66afdryqrzxxw057d1ygblc8wkqz6byz-zfs-user-0.7.11' from 'https://cache.nixos.org'...
copying path '/nix/store/shlc1z0lrp9vr6zwrmq27cyicfd1l3hl-libvirt-4.7.0' from 'https://cache.nixos.org'...
copying path '/nix/store/hwxwa21dqmi9n0vxifahc27mw3xrzc3d-terraform-provider-libvirt-0.4-bin' from 'https://cache.nixos.org'...
/nix/store/4ga8svq5y77bxkinkxpk0gkia7wi2m76-flpsed-0.7.3
/nix/store/hxqc349frnhjl4hiijyhq81qd2r79yfl-roccat-tools-5.7.0
/nix/store/hwxwa21dqmi9n0vxifahc27mw3xrzc3d-terraform-provider-libvirt-0.4-bin
/nix/store/jyz2yqm7xx72qpnf4iql5yn0s05g9p8x-terraform-provider-ibm-0.11.1-bin
```
