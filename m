From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mandoc: 1.13.4 -> 1.14.3
Date: Thu, 29 Mar 2018 22:07:36 +0000
Message-ID: <38078.c377387344@nixpkgs.nixlore.dev>
In-Reply-To: <38078@nixpkgs.nixlore.dev>
References: <38078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38078#issuecomment-377387344
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38078&attempt_id=e89271d2-b081-4d0e-a267-2f2310f580ba)

Attempted: mandoc

Partial log (click to expand)
```
source root is mandoc-1.14.3
setting SOURCE_DATE_EPOCH to timestamp 1501936822 of file mandoc-1.14.3/tree.c
patching sources
updateAutotoolsGnuConfigScriptsPhase
configuring
configure flags: --prefix=/nix/store/2jrj8jfpnfiz03xngmrw0s2fgiq269l5-mandoc-1.14.3
config.log: writing...
env: 'make': No such file or directory
builder for '/nix/store/f091w0j01pbjmx0b5sgkmfkqbkxpij5h-mandoc-1.14.3.drv' failed with exit code 127
[31;1merror:[0m build of '/nix/store/f091w0j01pbjmx0b5sgkmfkqbkxpij5h-mandoc-1.14.3.drv' failed
```
