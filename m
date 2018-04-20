From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ircdHybrid: 8.2.22 -> 8.2.24
Date: Fri, 20 Apr 2018 11:27:51 +0000
Message-ID: <39221.c383067614@nixpkgs.nixlore.dev>
In-Reply-To: <39221@nixpkgs.nixlore.dev>
References: <39221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39221#issuecomment-383067614
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39221&attempt_id=61405846-bc67-4152-b123-731e55f56509)

Attempted: ircdHybrid

Partial log (click to expand)
```
shrinking /nix/store/7nk1y8ymkcp49zdpx8k8y5zhijhlr9lk-ircd-hybrid-8.2.24/lib/ircd-hybrid/modules/m_die.so
shrinking /nix/store/7nk1y8ymkcp49zdpx8k8y5zhijhlr9lk-ircd-hybrid-8.2.24/lib/ircd-hybrid/modules/m_bmask.so
shrinking /nix/store/7nk1y8ymkcp49zdpx8k8y5zhijhlr9lk-ircd-hybrid-8.2.24/bin/ircd
shrinking /nix/store/7nk1y8ymkcp49zdpx8k8y5zhijhlr9lk-ircd-hybrid-8.2.24/bin/mkpasswd
gzipping man pages under /nix/store/7nk1y8ymkcp49zdpx8k8y5zhijhlr9lk-ircd-hybrid-8.2.24/share/man/
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7nk1y8ymkcp49zdpx8k8y5zhijhlr9lk-ircd-hybrid-8.2.24/lib  /nix/store/7nk1y8ymkcp49zdpx8k8y5zhijhlr9lk-ircd-hybrid-8.2.24/bin
patching script interpreter paths in /nix/store/7nk1y8ymkcp49zdpx8k8y5zhijhlr9lk-ircd-hybrid-8.2.24
checking for references to /build in /nix/store/7nk1y8ymkcp49zdpx8k8y5zhijhlr9lk-ircd-hybrid-8.2.24...
/nix/store/7nk1y8ymkcp49zdpx8k8y5zhijhlr9lk-ircd-hybrid-8.2.24
```
