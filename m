From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.cram: fix tests
Date: Mon, 19 Feb 2018 20:36:11 +0000
Message-ID: <35191.c366797044@nixpkgs.nixlore.dev>
In-Reply-To: <35191@nixpkgs.nixlore.dev>
References: <35191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35191#issuecomment-366797044
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35191&attempt_id=495c3d31-0d90-4cb9-a77b-1976db45eec8)

Partial log (click to expand)
```
cannot build derivation ‘/nix/store/dhkydvn44w5i5k9xmmr8xp3jn0fvhkg8-python3-3.6.4.drv’: 12 dependencies couldn't be built
cannot build derivation ‘/nix/store/a20491zrwkkpqvvpgxry5h84givgb2ak-hook.drv’: 4 dependencies couldn't be built
cannot build derivation ‘/nix/store/w7jmiij7vxr4byq95v4h4f684lc8k99k-hook.drv’: 4 dependencies couldn't be built
cannot build derivation ‘/nix/store/ykl4v3dc627lkvg30fi4lghnw1891xqs-python2.7-bootstrapped-pip-9.0.1.drv’: 5 dependencies couldn't be built
cannot build derivation ‘/nix/store/nxqn06wv9ijrjm7ksgawj8hcrzq9zj0q-python3.6-bootstrapped-pip-9.0.1.drv’: 5 dependencies couldn't be built
cannot build derivation ‘/nix/store/d7kpi4glh11v22pxf0iixcx2m2cnwcli-python2.7-setuptools-38.4.0.drv’: 5 dependencies couldn't be built
cannot build derivation ‘/nix/store/ypbdhzzqz5b8b9higzjqqc7lkfxxw7vj-python3.6-setuptools-38.4.0.drv’: 5 dependencies couldn't be built
cannot build derivation ‘/nix/store/8zv577449is449glw688hxhyl4lxwapp-python2.7-cram-0.7.drv’: 8 dependencies couldn't be built
cannot build derivation ‘/nix/store/fkjgd9hlv9an5d6pwzxdaa40mwaxqy5h-python3.6-cram-0.7.drv’: 8 dependencies couldn't be built
error: build of ‘/nix/store/8zv577449is449glw688hxhyl4lxwapp-python2.7-cram-0.7.drv’, ‘/nix/store/fkjgd9hlv9an5d6pwzxdaa40mwaxqy5h-python3.6-cram-0.7.drv’ failed
```
