From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bloop: 1.0.0-M11 -> 1.0.0
Date: Sat, 21 Jul 2018 14:22:54 +0000
Message-ID: <43879.c406799838@nixpkgs.nixlore.dev>
In-Reply-To: <43879@nixpkgs.nixlore.dev>
References: <43879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43879#issuecomment-406799838
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43879&attempt_id=164e973a-e347-41f6-ac3f-6b1e8e65e7b5)

Attempted: bloop

Partial log (click to expand)
```
copying path '/nix/store/jsciw7fszqwxdj10bvs05pz0sr73r7kf-ng.py' from 'https://cache.nixos.org'...
copying path '/nix/store/5rwgvbangr19ys64qcg40igilamgg2fn-openjdk-8u172b11-jre' from 'https://cache.nixos.org'...
copying path '/nix/store/ilqg5j6znhvnardzvv62avxsk2787fa4-coursier-1.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/s3v1035iywa5xd3sxwa0hyyms2p2sp9a-openjdk-8u172b11' from 'https://cache.nixos.org'...
building '/nix/store/fqjifzlp7h9njafdy5kw4wc5va9ldjvj-bloop-deps-1.0.0.drv'...
/nix/store/ilqg5j6znhvnardzvv62avxsk2787fa4-coursier-1.0.1/bin/coursier: /nix/store/ilqg5j6znhvnardzvv62avxsk2787fa4-coursier-1.0.1/bin/.coursier-wrapped: /usr/bin/env: bad interpreter: No such file or directory
/nix/store/ilqg5j6znhvnardzvv62avxsk2787fa4-coursier-1.0.1/bin/coursier: line 3: /nix/store/ilqg5j6znhvnardzvv62avxsk2787fa4-coursier-1.0.1/bin/.coursier-wrapped: Success
builder for '/nix/store/fqjifzlp7h9njafdy5kw4wc5va9ldjvj-bloop-deps-1.0.0.drv' failed with exit code 127
cannot build derivation '/nix/store/5z69iwjd32zwpq23q3hm3snafr25r0gb-bloop-1.0.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/5z69iwjd32zwpq23q3hm3snafr25r0gb-bloop-1.0.0.drv' failed
```
