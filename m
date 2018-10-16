From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Flexget: 2.15.1 -> 2.16.2
Date: Tue, 16 Oct 2018 22:47:57 +0000
Message-ID: <48583.c430427895@nixpkgs.nixlore.dev>
In-Reply-To: <48583@nixpkgs.nixlore.dev>
References: <48583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48583#issuecomment-430427895
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48583&attempt_id=d5908f0c-9391-4508-b7e2-1f33c324ddab)

Attempted: flexget

Partial log (click to expand)
```
Successfully installed FlexGet-2.16.2
/private/tmp/nix-build-FlexGet-2.16.2.drv-0/FlexGet-2.16.2
glibPreFixupPhase
post-installation fixup
strip is /nix/store/53nysl8bqwxihwzs1pgwka20nf8mbvlp-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/gkmyagfnlc4qc29lb0pjxnk1xwzixp3a-FlexGet-2.16.2/lib  /nix/store/gkmyagfnlc4qc29lb0pjxnk1xwzixp3a-FlexGet-2.16.2/bin
patching script interpreter paths in /nix/store/gkmyagfnlc4qc29lb0pjxnk1xwzixp3a-FlexGet-2.16.2
wrapping `/nix/store/gkmyagfnlc4qc29lb0pjxnk1xwzixp3a-FlexGet-2.16.2/bin/flexget'...
wrapping `/nix/store/gkmyagfnlc4qc29lb0pjxnk1xwzixp3a-FlexGet-2.16.2/bin/flexget-headless'...
pytestcachePhase
```
