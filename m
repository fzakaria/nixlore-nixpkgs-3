From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker does not build with systemd 230 (unstable branch)
Date: Sun, 29 May 2016 04:21:49 +0000
Message-ID: <15796.c222341961@nixpkgs.nixlore.dev>
In-Reply-To: <15796@nixpkgs.nixlore.dev>
References: <15796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15796#issuecomment-222341961
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

error message is

```
...
---> Making bundle: dynbinary (in bundles/1.10.3/dynbinary)
Created binary: bundles/1.10.3/dynbinary/dockerinit-1.10.3
Building: bundles/1.10.3/dynbinary/docker-1.10.3
# pkg-config --cflags libsystemd-journal
Package libsystemd-journal was not found in the pkg-config search path.
Perhaps you should add the directory containing `libsystemd-journal.pc'
to the PKG_CONFIG_PATH environment variable
No package 'libsystemd-journal' found
pkg-config: exit status 1
builder for ‘/nix/store/75icrrwznljd766zn18h172hsdmdfv66-docker-1.10.3.drv’ failed with exit code 1
error: build of ‘/nix/store/75icrrwznljd766zn18h172hsdmdfv66-docker-1.10.3.drv’ failed
/run/current-system/sw/bin/nix-shell: failed to build all dependencies
```
