From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gawk: 4.2.0 -> 4.2.1
Date: Wed, 28 Feb 2018 23:42:00 +0000
Message-ID: <36126.c369422777@nixpkgs.nixlore.dev>
In-Reply-To: <36126@nixpkgs.nixlore.dev>
References: <36126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36126#issuecomment-369422777
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36126&attempt_id=f9b5bcbd-defb-4ff3-ba72-fac5ee78deca)

Partial log (click to expand)
```
post-installation fixup
strip is /nix/store/4q1c84f1ynfvsd85a932375sg0jc89v8-bootstrap-tools/bin/strip
stripping (with command strip and flags -S) in /nix/store/xvxdawxdlm6kl05sglybay02d2hpbp9f-gawk-4.2.1/lib  /nix/store/xvxdawxdlm6kl05sglybay02d2hpbp9f-gawk-4.2.1/libexec  /nix/store/xvxdawxdlm6kl05sglybay02d2hpbp9f-gawk-4.2.1/bin
patching script interpreter paths in /nix/store/xvxdawxdlm6kl05sglybay02d2hpbp9f-gawk-4.2.1
strip is /nix/store/4q1c84f1ynfvsd85a932375sg0jc89v8-bootstrap-tools/bin/strip
patching script interpreter paths in /nix/store/0s0ps34jgi4ryq76kpk6xs6rqw4gbli2-gawk-4.2.1-info
gzipping man pages under /nix/store/y1zbd5n23rl25kxlf5wk08an4kqbl2wm-gawk-4.2.1-man/share/man/
strip is /nix/store/4q1c84f1ynfvsd85a932375sg0jc89v8-bootstrap-tools/bin/strip
patching script interpreter paths in /nix/store/y1zbd5n23rl25kxlf5wk08an4kqbl2wm-gawk-4.2.1-man
/nix/store/xvxdawxdlm6kl05sglybay02d2hpbp9f-gawk-4.2.1
```
