From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asterisk: 14.6.1 -> 15.3.0, 13.17.1 -> 13.20.0
Date: Sun, 22 Apr 2018 01:50:41 +0000
Message-ID: <38889.c383348196@nixpkgs.nixlore.dev>
In-Reply-To: <38889@nixpkgs.nixlore.dev>
References: <38889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38889#issuecomment-383348196
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38889&attempt_id=398e591c-7f1a-40e1-b64c-8b122ab370de)

Attempted: asterisk

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/267dy85myng5fsjxlprhxvjkj9087jnq-asterisk-15.3.0
/nix/store/267dy85myng5fsjxlprhxvjkj9087jnq-asterisk-15.3.0/sbin/astversion: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/267dy85myng5fsjxlprhxvjkj9087jnq-asterisk-15.3.0/sbin/astgenkey: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/267dy85myng5fsjxlprhxvjkj9087jnq-asterisk-15.3.0/sbin/autosupport: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/267dy85myng5fsjxlprhxvjkj9087jnq-asterisk-15.3.0/sbin/safe_asterisk: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/267dy85myng5fsjxlprhxvjkj9087jnq-asterisk-15.3.0/var/lib/asterisk/scripts/ast_logescalator: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/267dy85myng5fsjxlprhxvjkj9087jnq-asterisk-15.3.0/var/lib/asterisk/scripts/ast_loggrabber: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/267dy85myng5fsjxlprhxvjkj9087jnq-asterisk-15.3.0/var/lib/asterisk/scripts/ast_coredumper: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/267dy85myng5fsjxlprhxvjkj9087jnq-asterisk-15.3.0...
moving /nix/store/267dy85myng5fsjxlprhxvjkj9087jnq-asterisk-15.3.0/sbin/* to /nix/store/267dy85myng5fsjxlprhxvjkj9087jnq-asterisk-15.3.0/bin
```
