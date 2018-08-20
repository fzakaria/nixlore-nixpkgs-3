From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krb5: add linux keyring support
Date: Mon, 20 Aug 2018 02:48:10 +0000
Message-ID: <45360.c414182826@nixpkgs.nixlore.dev>
In-Reply-To: <45360@nixpkgs.nixlore.dev>
References: <45360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45360#issuecomment-414182826
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45360&attempt_id=d5a22e8a-013a-43cd-a42f-2e385b40a3d9)

Attempted: krb5

Partial log (click to expand)
```
shrinking /nix/store/8c0q7r0z0nrp1qpk4mn39fqmwarpyywz-krb5-1.15.2-dev/bin/ksu
shrinking /nix/store/8c0q7r0z0nrp1qpk4mn39fqmwarpyywz-krb5-1.15.2-dev/bin/uuclient
shrinking /nix/store/8c0q7r0z0nrp1qpk4mn39fqmwarpyywz-krb5-1.15.2-dev/bin/sim_client
strip is /nix/store/553rihc190vsyy8b22iqcq25a6489h8y-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8c0q7r0z0nrp1qpk4mn39fqmwarpyywz-krb5-1.15.2-dev/lib  /nix/store/8c0q7r0z0nrp1qpk4mn39fqmwarpyywz-krb5-1.15.2-dev/bin
patching script interpreter paths in /nix/store/8c0q7r0z0nrp1qpk4mn39fqmwarpyywz-krb5-1.15.2-dev
/nix/store/8c0q7r0z0nrp1qpk4mn39fqmwarpyywz-krb5-1.15.2-dev/bin/compile_et: interpreter directive changed from "/bin/sh" to "/nix/store/79b6s2wql94lwk8dyib2jc4fq8ixl13f-bash-4.4-p23/bin/sh"
/nix/store/8c0q7r0z0nrp1qpk4mn39fqmwarpyywz-krb5-1.15.2-dev/bin/k5srvutil: interpreter directive changed from "/bin/sh" to "/nix/store/79b6s2wql94lwk8dyib2jc4fq8ixl13f-bash-4.4-p23/bin/sh"
/nix/store/8c0q7r0z0nrp1qpk4mn39fqmwarpyywz-krb5-1.15.2-dev/bin/krb5-config: interpreter directive changed from "/bin/sh" to "/nix/store/79b6s2wql94lwk8dyib2jc4fq8ixl13f-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/8c0q7r0z0nrp1qpk4mn39fqmwarpyywz-krb5-1.15.2-dev...
```
