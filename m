From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbcl updated, tested on nixos x86_64
Date: Wed, 31 Oct 2018 22:57:54 +0000
Message-ID: <49558.c434875878@nixpkgs.nixlore.dev>
In-Reply-To: <49558@nixpkgs.nixlore.dev>
References: <49558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49558#issuecomment-434875878
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49558&attempt_id=d095029b-557b-4898-a1fa-47c13e25779b)

Attempted: maxima

Partial log (click to expand)
```
post-installation fixup
gzipping man pages under /nix/store/an0klmjl0r67sdzhgrnfi5ail86sqq4i-maxima-5.41.0/share/man/
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/an0klmjl0r67sdzhgrnfi5ail86sqq4i-maxima-5.41.0/lib  /nix/store/an0klmjl0r67sdzhgrnfi5ail86sqq4i-maxima-5.41.0/libexec  /nix/store/an0klmjl0r67sdzhgrnfi5ail86sqq4i-maxima-5.41.0/bin
patching script interpreter paths in /nix/store/an0klmjl0r67sdzhgrnfi5ail86sqq4i-maxima-5.41.0
/nix/store/an0klmjl0r67sdzhgrnfi5ail86sqq4i-maxima-5.41.0/bin/.maxima-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/sh"
/nix/store/an0klmjl0r67sdzhgrnfi5ail86sqq4i-maxima-5.41.0/bin/.rmaxima-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/sh"
/nix/store/an0klmjl0r67sdzhgrnfi5ail86sqq4i-maxima-5.41.0/bin/.xmaxima-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/sh"
/nix/store/an0klmjl0r67sdzhgrnfi5ail86sqq4i-maxima-5.41.0/libexec/maxima/5.41.0/mgnuplot: interpreter directive changed from "/bin/sh" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/sh"
/nix/store/an0klmjl0r67sdzhgrnfi5ail86sqq4i-maxima-5.41.0
```
