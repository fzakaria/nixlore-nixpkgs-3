From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bump libosinfo packages
Date: Wed, 21 Aug 2019 09:06:26 +0000
Message-ID: <67147.c523368694@nixpkgs.nixlore.dev>
In-Reply-To: <67147@nixpkgs.nixlore.dev>
References: <67147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67147#issuecomment-523368694
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmmm, `gnome3.boxes virtmanager` both seem to fail because xen isn't able to be built, however, that seems to be broken by glusterfs being bumped to >=6. How these packages are still able to be built on master, I have no idea.

Also, seeing that i can't check the derivation, I'm not sure if it's possible to actually build xen on master
```
these derivations will be built:
  /nix/store/cikgf51va5gjhdmy91kcj2cf9zhxl73k-xen-4.8.3.drv
error: some outputs of '/nix/store/cikgf51va5gjhdmy91kcj2cf9zhxl73k-xen-4.8.3.drv' are not valid, so checking is not possible
```
