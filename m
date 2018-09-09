From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.cozy: Disable on python2
Date: Sun, 09 Sep 2018 19:33:10 +0000
Message-ID: <46436.c419739208@nixpkgs.nixlore.dev>
In-Reply-To: <46436@nixpkgs.nixlore.dev>
References: <46436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46436#issuecomment-419739208
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46436&attempt_id=ff530590-64c4-4706-908c-dd723f9b68c5)

Attempted: python36Packages.cozy

The following builds were skipped because they don't evaluate on aarch64-linux: python27Packages.cozy

Partial log (click to expand)
```
  /nix/store/wm843yjqq65pxzashi4fvzrzvbarjh5n-python3.6-python-igraph-0.7.1.post6
copying path '/nix/store/v8kb740pa7p153j9cnzmsbzfml6wwar7-python3.6-dictionaries-0.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/kzb8jxi6p910v3qa6fj5v3wj5ywvah3s-python3.6-ordered-set-3.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/l1a0didjvd19fqbzc2x76asdi3j6s166-python3.6-oset-0.1.3' from 'https://cache.nixos.org'...
copying path '/nix/store/34rmn4s4mj59nx34f0ls0jaccg42l9ra-igraph' from 'https://cache.nixos.org'...
copying path '/nix/store/4rrqksfqam1949shkmna89z1klalf3f4-z3-4.7.1-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/wm843yjqq65pxzashi4fvzrzvbarjh5n-python3.6-python-igraph-0.7.1.post6' from 'https://cache.nixos.org'...
copying path '/nix/store/vcza8cr6c23aa61ddzncy7syvxlsk3a5-z3-4.7.1-python' from 'https://cache.nixos.org'...
copying path '/nix/store/ba2scywcmcsszn5xicgjnaba59cj1i2p-python3.6-cozy-2.0a1' from 'https://cache.nixos.org'...
/nix/store/ba2scywcmcsszn5xicgjnaba59cj1i2p-python3.6-cozy-2.0a1
```
