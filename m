From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] broken darwin packages (d)
Date: Thu, 20 Sep 2018 20:39:29 +0000
Message-ID: <47051.c423325299@nixpkgs.nixlore.dev>
In-Reply-To: <47051@nixpkgs.nixlore.dev>
References: <47051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47051#issuecomment-423325299
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47051&attempt_id=18587f54-9d70-4401-a966-6bda49be49cd)

Attempted: dico, docker-proxy

The following builds were skipped because they don't evaluate on aarch64-linux: dolphinEmuMaster

Partial log (click to expand)
```
  /nix/store/3m1r680im690fm4nz9n3sbgml140fhhh-gsasl-1.8.0
  /nix/store/6zdds0wws24xi334vbqvm513pr4vdaf4-docker-proxy-7b2b1feb1de4817d522cc372af149ff48d25028e-bin
  /nix/store/nsbj7qxfy4saagwp0gfw5c4nncndri5b-dico-2.6
  /nix/store/qbilyvs2hg30jd5arp9fpbqz1j31vg33-libidn-1.35
copying path '/nix/store/6zdds0wws24xi334vbqvm513pr4vdaf4-docker-proxy-7b2b1feb1de4817d522cc372af149ff48d25028e-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/qbilyvs2hg30jd5arp9fpbqz1j31vg33-libidn-1.35' from 'https://cache.nixos.org'...
copying path '/nix/store/3m1r680im690fm4nz9n3sbgml140fhhh-gsasl-1.8.0' from 'https://cache.nixos.org'...
copying path '/nix/store/nsbj7qxfy4saagwp0gfw5c4nncndri5b-dico-2.6' from 'https://cache.nixos.org'...
/nix/store/nsbj7qxfy4saagwp0gfw5c4nncndri5b-dico-2.6
/nix/store/6zdds0wws24xi334vbqvm513pr4vdaf4-docker-proxy-7b2b1feb1de4817d522cc372af149ff48d25028e-bin
```
