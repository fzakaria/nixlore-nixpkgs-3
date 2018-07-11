From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix dockertools.pullImage on darwin
Date: Wed, 11 Jul 2018 18:54:49 +0000
Message-ID: <41908.c404274506@nixpkgs.nixlore.dev>
In-Reply-To: <41908@nixpkgs.nixlore.dev>
References: <41908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41908#issuecomment-404274506
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41908&attempt_id=86f7605b-18b7-4a83-91ae-de126d1bbcfe)

Attempted: skopeo

Partial log (click to expand)
```
  /nix/store/daxwjb9rs15hjk48g2hyhxibvcgbiyac-ostree-2018.6
  /nix/store/lrryp7v0q9mhrwwnhf63v9yvrkp2df1m-skopeo-0.1.30-bin
  /nix/store/pvlrqiwqkm64sprlq73zyk4dfxr47q56-thin-provisioning-tools-0.7.6
copying path '/nix/store/baaaaqrjjmyjgx9r8papjq5f7pv9928m-skopeo-default-policy.json' from 'https://cache.nixos.org'...
copying path '/nix/store/83ikzl794c4asbs5j5r3byv1vg6qqigh-libaio-0.3.110' from 'https://cache.nixos.org'...
copying path '/nix/store/daxwjb9rs15hjk48g2hyhxibvcgbiyac-ostree-2018.6' from 'https://cache.nixos.org'...
copying path '/nix/store/pvlrqiwqkm64sprlq73zyk4dfxr47q56-thin-provisioning-tools-0.7.6' from 'https://cache.nixos.org'...
copying path '/nix/store/453a18ic6vfsa58367s2xjdvyic05x7p-lvm2-2.02.177' from 'https://cache.nixos.org'...
copying path '/nix/store/lrryp7v0q9mhrwwnhf63v9yvrkp2df1m-skopeo-0.1.30-bin' from 'https://cache.nixos.org'...
/nix/store/lrryp7v0q9mhrwwnhf63v9yvrkp2df1m-skopeo-0.1.30-bin
```
