From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jirafeau: init at 4.1.1 + module
Date: Tue, 18 Feb 2020 16:48:19 +0000
Message-ID: <79363.r360501558@nixpkgs.nixlore.dev>
In-Reply-To: <79363@nixpkgs.nixlore.dev>
References: <79363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79363#pullrequestreview-360501558
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

diff LGTM (but I'm not great at nixos modules)

```
[4 built, 0.0 MiB DL]
https://github.com/NixOS/nixpkgs/pull/79363
1 package blacklisted:
tests.nixos-functions.nixos-test

1 package built:
jirafeau
```

however, running the tests i get:
```
machine: connected to guest root shell
machine: (connecting took 0.00 seconds)
(0.00 seconds)
error: [Errno 32] Broken pipe
cleaning up
killing machine (pid 9)
(0.00 seconds)
builder for '/nix/store/170yvxcmcv3dvwdx98a8hsqk3k3y9mhc-vm-test-run-jirafeau.drv' failed with exit code 1
error: build of '/nix/store/170yvxcmcv3dvwdx98a8hsqk3k3y9mhc-vm-test-run-jirafeau.drv' failed
```
