From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] log4cplus: 1.2.0 -> 2.0.2
Date: Mon, 10 Sep 2018 22:20:40 +0000
Message-ID: <46233.c420080633@nixpkgs.nixlore.dev>
In-Reply-To: <46233@nixpkgs.nixlore.dev>
References: <46233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46233#issuecomment-420080633
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46233&attempt_id=7687a331-aa07-4387-8c81-ff7dafa06ad3)

Attempted: kea

Partial log (click to expand)
```
shrinking /nix/store/xyk8khrd8y9w51n1f9c3kpb9fvnddl3z-kea-1.4.0/sbin/kea-lfc
gzipping man pages under /nix/store/xyk8khrd8y9w51n1f9c3kpb9fvnddl3z-kea-1.4.0/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xyk8khrd8y9w51n1f9c3kpb9fvnddl3z-kea-1.4.0/lib  /nix/store/xyk8khrd8y9w51n1f9c3kpb9fvnddl3z-kea-1.4.0/bin  /nix/store/xyk8khrd8y9w51n1f9c3kpb9fvnddl3z-kea-1.4.0/sbin
patching script interpreter paths in /nix/store/xyk8khrd8y9w51n1f9c3kpb9fvnddl3z-kea-1.4.0
/nix/store/xyk8khrd8y9w51n1f9c3kpb9fvnddl3z-kea-1.4.0/sbin/kea-admin: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/xyk8khrd8y9w51n1f9c3kpb9fvnddl3z-kea-1.4.0/sbin/keactrl: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/xyk8khrd8y9w51n1f9c3kpb9fvnddl3z-kea-1.4.0...
moving /nix/store/xyk8khrd8y9w51n1f9c3kpb9fvnddl3z-kea-1.4.0/sbin/* to /nix/store/xyk8khrd8y9w51n1f9c3kpb9fvnddl3z-kea-1.4.0/bin
/nix/store/xyk8khrd8y9w51n1f9c3kpb9fvnddl3z-kea-1.4.0
```
