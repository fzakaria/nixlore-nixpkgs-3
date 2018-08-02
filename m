From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Python interpreter updates
Date: Thu, 02 Aug 2018 15:28:05 +0000
Message-ID: <44359.c409967270@nixpkgs.nixlore.dev>
In-Reply-To: <44359@nixpkgs.nixlore.dev>
References: <44359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44359#issuecomment-409967270
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44359&attempt_id=ccd37598-e77c-4bca-bccc-ee19984a23dd)

Attempted: python34, python35

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/qxli28dnhvw1drb4pri5zjymzzp126jj-python3-3.5.6
/nix/store/qxli28dnhvw1drb4pri5zjymzzp126jj-python3-3.5.6/lib/python3.5/plat-linux/regen: interpreter directive changed from " /bin/sh" to "/nix/store/lw7xaqhakk0i1c631m3cvac3x4lc5gr5-bash-4.4-p12/bin/sh"
/nix/store/qxli28dnhvw1drb4pri5zjymzzp126jj-python3-3.5.6/lib/python3.5/config-3.5m/install-sh: interpreter directive changed from "/bin/sh" to "/nix/store/lw7xaqhakk0i1c631m3cvac3x4lc5gr5-bash-4.4-p12/bin/sh"
/nix/store/qxli28dnhvw1drb4pri5zjymzzp126jj-python3-3.5.6/lib/python3.5/config-3.5m/makesetup: interpreter directive changed from " /bin/sh" to "/nix/store/lw7xaqhakk0i1c631m3cvac3x4lc5gr5-bash-4.4-p12/bin/sh"
/nix/store/qxli28dnhvw1drb4pri5zjymzzp126jj-python3-3.5.6/lib/python3.5/ctypes/macholib/fetch_macholib: interpreter directive changed from "/bin/sh" to "/nix/store/lw7xaqhakk0i1c631m3cvac3x4lc5gr5-bash-4.4-p12/bin/sh"
/nix/store/qxli28dnhvw1drb4pri5zjymzzp126jj-python3-3.5.6/bin/python3.5m-config: interpreter directive changed from "/bin/sh" to "/nix/store/lw7xaqhakk0i1c631m3cvac3x4lc5gr5-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/qxli28dnhvw1drb4pri5zjymzzp126jj-python3-3.5.6...
wrong ELF type
/nix/store/gqk996vj0a14n4brqs8b83ciy2v2gy5p-python3-3.4.9
/nix/store/qxli28dnhvw1drb4pri5zjymzzp126jj-python3-3.5.6
```
