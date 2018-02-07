From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] afew: 1.2.0 -> 1.3.0
Date: Wed, 07 Feb 2018 05:15:27 +0000
Message-ID: <34686.c363659846@nixpkgs.nixlore.dev>
In-Reply-To: <34686@nixpkgs.nixlore.dev>
References: <34686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34686#issuecomment-363659846
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34686&attempt_id=8189edf7-fc64-4d5e-b08c-eac1b670d83d)

Partial log (click to expand)
```
install -m0644 doc/_build/man/man5/notmuch-hooks.5.gz //nix/store/ghzh2nn86ykbmzcm7270rz7d9vjwyzb6-notmuch-0.26/share/man/man5
install -m0644 doc/_build/man/man7/notmuch-search-terms.7.gz doc/_build/man/man7/notmuch-properties.7.gz //nix/store/ghzh2nn86ykbmzcm7270rz7d9vjwyzb6-notmuch-0.26/share/man/man7
cd //nix/store/ghzh2nn86ykbmzcm7270rz7d9vjwyzb6-notmuch-0.26/share/man/man1 && ln -sf notmuch.1.gz notmuch-setup.1.gz
glibPreFixupPhase
post-installation fixup
couldn't find libtalloc in nix store
builder for '/nix/store/m0ggb2ffq4wpjnlpi8ngy6p7grcm1d00-notmuch-0.26.drv' failed with exit code 1
cannot build derivation '/nix/store/3hdqk4qiy1hllla7x35dxsnay6zqgz5h-python3.6-python-notmuch-0.26.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/v8mc0bhi3m8pli80ffzyfq4r18k3d88g-afew-1.3.0.drv': 2 dependencies couldn't be built
error: build of '/nix/store/v8mc0bhi3m8pli80ffzyfq4r18k3d88g-afew-1.3.0.drv' failed
```
