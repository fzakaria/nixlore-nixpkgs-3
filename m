From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxml2: fix CVE-2018-14567 & CVE-2018-14404
Date: Wed, 15 Aug 2018 21:21:21 +0000
Message-ID: <45086.c413341310@nixpkgs.nixlore.dev>
In-Reply-To: <45086@nixpkgs.nixlore.dev>
References: <45086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45086#issuecomment-413341310
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45086&attempt_id=06d6748b-7c6e-491a-b880-5fee98babd5d)

Attempted: libxml2

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/wzypyc17jmsd7yanp0a8j44pncdkaxj6-libxml2-2.9.8-py/lib
patching script interpreter paths in /nix/store/wzypyc17jmsd7yanp0a8j44pncdkaxj6-libxml2-2.9.8-py
checking for references to /build in /nix/store/wzypyc17jmsd7yanp0a8j44pncdkaxj6-libxml2-2.9.8-py...
Moving /nix/store/96cw1a2jjxdd7jgzwq4p81qj6xhkj4wk-libxml2-2.9.8-bin/bin/xml2-config to /nix/store/mb9pccqkzz86h650lvwgqdr7sw22bj03-libxml2-2.9.8-dev/bin/xml2-config
rmdir: failed to remove '/nix/store/96cw1a2jjxdd7jgzwq4p81qj6xhkj4wk-libxml2-2.9.8-bin/bin': Directory not empty
Moving /nix/store/c0d86q06kl7riv3a0m1yyzbgd2pyvypv-libxml2-2.9.8/lib/xml2Conf.sh to /nix/store/mb9pccqkzz86h650lvwgqdr7sw22bj03-libxml2-2.9.8-dev/lib/xml2Conf.sh
rmdir: failed to remove '/nix/store/c0d86q06kl7riv3a0m1yyzbgd2pyvypv-libxml2-2.9.8/lib': Directory not empty
Moving /nix/store/lgcrghjjpksj52zjqfmkhzvlhcialr5n-libxml2-2.9.8-man/share/man/man1 to /nix/store/96cw1a2jjxdd7jgzwq4p81qj6xhkj4wk-libxml2-2.9.8-bin/share/man/man1
rmdir: failed to remove '/nix/store/lgcrghjjpksj52zjqfmkhzvlhcialr5n-libxml2-2.9.8-man/share/man': Directory not empty
/nix/store/96cw1a2jjxdd7jgzwq4p81qj6xhkj4wk-libxml2-2.9.8-bin
```
