From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] botan: 2.6.0 -> 2.7.0
Date: Sun, 08 Jul 2018 21:36:55 +0000
Message-ID: <43223.c403319098@nixpkgs.nixlore.dev>
In-Reply-To: <43223@nixpkgs.nixlore.dev>
References: <43223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43223#issuecomment-403319098
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43223&attempt_id=4c8e5be4-3c1c-4a27-8ef2-817d3d8da3e4)

Attempted: kea, botan2

The following builds were skipped because they don't evaluate on x86_64-darwin: powerdns, neopg, biboumi

Partial log (click to expand)
```
make[2]: Leaving directory '/private/tmp/nix-build-kea-1.3.0.drv-0/kea-1.3.0/m4macros'
make[1]: Leaving directory '/private/tmp/nix-build-kea-1.3.0.drv-0/kea-1.3.0/m4macros'
post-installation fixup
gzipping man pages under /nix/store/1nhisdhbx9by7dqrjqzix9gfi0bard21-kea-1.3.0/share/man/
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/1nhisdhbx9by7dqrjqzix9gfi0bard21-kea-1.3.0/lib  /nix/store/1nhisdhbx9by7dqrjqzix9gfi0bard21-kea-1.3.0/bin  /nix/store/1nhisdhbx9by7dqrjqzix9gfi0bard21-kea-1.3.0/sbin
patching script interpreter paths in /nix/store/1nhisdhbx9by7dqrjqzix9gfi0bard21-kea-1.3.0
/nix/store/1nhisdhbx9by7dqrjqzix9gfi0bard21-kea-1.3.0/sbin/kea-admin: interpreter directive changed from "/bin/sh" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/sh"
/nix/store/1nhisdhbx9by7dqrjqzix9gfi0bard21-kea-1.3.0/sbin/keactrl: interpreter directive changed from "/bin/sh" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/sh"
moving /nix/store/1nhisdhbx9by7dqrjqzix9gfi0bard21-kea-1.3.0/sbin/* to /nix/store/1nhisdhbx9by7dqrjqzix9gfi0bard21-kea-1.3.0/bin
```
