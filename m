From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: Avoid patchShebangs in the darwin build
Date: Wed, 27 Dec 2017 00:50:40 +0000
Message-ID: <33084.r85601663@nixpkgs.nixlore.dev>
In-Reply-To: <33084@nixpkgs.nixlore.dev>
References: <33084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33084#pullrequestreview-85601663
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-linux

```
cannot build derivation ‘/nix/store/snn1c2g9395apg9m0bnlgmnm0wp77ygg-yaml-0.8.25.drv’: 17 dependencies couldn't be built
cannot build derivation ‘/nix/store/ig7gi36gxa21h2wvfn8kgkh9cjsnmn0c-x509-system-1.6.6.drv’: 6 dependencies couldn't be built
cannot build derivation ‘/nix/store/h8f6mdfmskcl45b5h5hxfpyvqap9piki-x509-validation-1.6.9.drv’: 15 dependencies couldn't be built
cannot build derivation ‘/nix/store/vixjq0z2vncrg818pvklvij763jb40yk-tls-1.4.0.drv’: 14 dependencies couldn't be built
cannot build derivation ‘/nix/store/3hjqfnikz92994zk5nc5rwsv9b310sr1-connection-0.2.8.drv’: 11 dependencies couldn't be built
cannot build derivation ‘/nix/store/79y9yka3nc0hpamc6mv7f6xpv1vmi6v4-http-client-tls-0.3.5.1.drv’: 14 dependencies couldn't be built
cannot build derivation ‘/nix/store/0w7fzaykgyyc6cvwba15m1iwf34qz3jg-pandoc-2.0.5.drv’: 42 dependencies couldn't be built
cannot build derivation ‘/nix/store/faansijryr9m4nwsr4h6h98bhdijxx37-xen-4.5.5.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/dhhm1z5nrs3drcdgbyccv1sxnq1svn2l-libvirt-3.10.0.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/dhhm1z5nrs3drcdgbyccv1sxnq1svn2l-libvirt-3.10.0.drv’ failed
```
