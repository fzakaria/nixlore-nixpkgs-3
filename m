From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.HashDiff: init at 0.010
Date: Thu, 15 Nov 2018 11:28:56 +0000
Message-ID: <50243.c439009185@nixpkgs.nixlore.dev>
In-Reply-To: <50243@nixpkgs.nixlore.dev>
References: <50243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50243#issuecomment-439009185
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50243&attempt_id=088568b3-b5c6-45a3-b943-a4941861f1c3)

Attempted: perlPackages.HashDiff

Partial log (click to expand)
```
post-installation fixup
Moving /nix/store/m50zh56zxk4fjaq67f1zfwyz3gdr09x8-perl5.28.0-Hash-Diff-0.010/share/man/man3 to /nix/store/kpy5yymazvslf56600dikqy6s42w7xz8-perl5.28.0-Hash-Diff-0.010-devdoc/share/man/man3
Removing empty /nix/store/m50zh56zxk4fjaq67f1zfwyz3gdr09x8-perl5.28.0-Hash-Diff-0.010/share/man/ and (possibly) its parents
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/m50zh56zxk4fjaq67f1zfwyz3gdr09x8-perl5.28.0-Hash-Diff-0.010/lib
patching script interpreter paths in /nix/store/m50zh56zxk4fjaq67f1zfwyz3gdr09x8-perl5.28.0-Hash-Diff-0.010
gzipping man pages under /nix/store/kpy5yymazvslf56600dikqy6s42w7xz8-perl5.28.0-Hash-Diff-0.010-devdoc/share/man/
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/kpy5yymazvslf56600dikqy6s42w7xz8-perl5.28.0-Hash-Diff-0.010-devdoc
/nix/store/m50zh56zxk4fjaq67f1zfwyz3gdr09x8-perl5.28.0-Hash-Diff-0.010
```
