From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cscope: 15.8b -> 15.9
Date: Thu, 09 Aug 2018 01:26:29 +0000
Message-ID: <44788.c411607450@nixpkgs.nixlore.dev>
In-Reply-To: <44788@nixpkgs.nixlore.dev>
References: <44788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44788#issuecomment-411607450
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44788&attempt_id=73294f04-816b-4e25-b33f-83bca9c5fc12)

Attempted: cscope

Partial log (click to expand)
```
    defined: ring-insert, cscope-event-point, cscope-event-window,
    ring-empty-p, ring-remove, misc-user-event-p
post-installation fixup
gzipping man pages under /nix/store/gg18nwwb73myjjsknwxcp0l5jwdychqy-cscope-15.9/share/man/
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/gg18nwwb73myjjsknwxcp0l5jwdychqy-cscope-15.9/libexec  /nix/store/gg18nwwb73myjjsknwxcp0l5jwdychqy-cscope-15.9/bin
patching script interpreter paths in /nix/store/gg18nwwb73myjjsknwxcp0l5jwdychqy-cscope-15.9
/nix/store/gg18nwwb73myjjsknwxcp0l5jwdychqy-cscope-15.9/bin/ocs: interpreter directive changed from "/bin/sh" to "/nix/store/qb76s7s3p6pnsi7082sjfc7rb64f3s6a-bash-4.4-p23/bin/sh"
/nix/store/gg18nwwb73myjjsknwxcp0l5jwdychqy-cscope-15.9/libexec/cscope/cscope-indexer: interpreter directive changed from " /bin/sh" to "/nix/store/qb76s7s3p6pnsi7082sjfc7rb64f3s6a-bash-4.4-p23/bin/sh"
/nix/store/gg18nwwb73myjjsknwxcp0l5jwdychqy-cscope-15.9
```
