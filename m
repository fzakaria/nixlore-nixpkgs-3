From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postfix: 3.2.3 -> 3.2.4
Date: Tue, 12 Dec 2017 13:43:27 +0000
Message-ID: <32598.r82832732@nixpkgs.nixlore.dev>
In-Reply-To: <32598@nixpkgs.nixlore.dev>
References: <32598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32598#pullrequestreview-82832732
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success for system: x86_64-linux

```
stripping (with flags -S) in /nix/store/7q7c9cpqh2a38xczlzn17j1wkazrcasv-postfix-3.2.4/libexec  /nix/store/7q7c9cpqh2a38xczlzn17j1wkazrcasv-postfix-3.2.4/bin  /nix/store/7q7c9cpqh2a38xczlzn17j1wkazrcasv-postfix-3.2.4/sbin 
patching script interpreter paths in /nix/store/7q7c9cpqh2a38xczlzn17j1wkazrcasv-postfix-3.2.4
/nix/store/7q7c9cpqh2a38xczlzn17j1wkazrcasv-postfix-3.2.4/libexec/postfix/.postfix-script-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/sxwh6a4v8xdlvg4jf3vl2jh9l5760hsc-bash-4.4-p12/bin/sh"
/nix/store/7q7c9cpqh2a38xczlzn17j1wkazrcasv-postfix-3.2.4/libexec/postfix/postfix-tls-script: interpreter directive changed from "/bin/sh" to "/nix/store/sxwh6a4v8xdlvg4jf3vl2jh9l5760hsc-bash-4.4-p12/bin/sh"
/nix/store/7q7c9cpqh2a38xczlzn17j1wkazrcasv-postfix-3.2.4/libexec/postfix/.post-install-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/sxwh6a4v8xdlvg4jf3vl2jh9l5760hsc-bash-4.4-p12/bin/sh"
/nix/store/7q7c9cpqh2a38xczlzn17j1wkazrcasv-postfix-3.2.4/libexec/postfix/postfix-wrapper: interpreter directive changed from "/bin/sh" to "/nix/store/sxwh6a4v8xdlvg4jf3vl2jh9l5760hsc-bash-4.4-p12/bin/sh"
/nix/store/7q7c9cpqh2a38xczlzn17j1wkazrcasv-postfix-3.2.4/libexec/postfix/postmulti-script: interpreter directive changed from " /bin/sh" to "/nix/store/sxwh6a4v8xdlvg4jf3vl2jh9l5760hsc-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-postfix-3.2.4.drv-0 in /nix/store/7q7c9cpqh2a38xczlzn17j1wkazrcasv-postfix-3.2.4...
moving /nix/store/7q7c9cpqh2a38xczlzn17j1wkazrcasv-postfix-3.2.4/sbin/* to /nix/store/7q7c9cpqh2a38xczlzn17j1wkazrcasv-postfix-3.2.4/bin
/nix/store/7q7c9cpqh2a38xczlzn17j1wkazrcasv-postfix-3.2.4
```
