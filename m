From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fpart: 1.0.0 -> 1.1.0
Date: Wed, 21 Nov 2018 22:33:36 +0000
Message-ID: <50894.c440831867@nixpkgs.nixlore.dev>
In-Reply-To: <50894@nixpkgs.nixlore.dev>
References: <50894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50894#issuecomment-440831867
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50894&attempt_id=a636dd1a-b878-4047-8e17-514459217600)

Attempted: fpart

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/j8rxzjm14b48gnfysv1lqmvzvg4li7jm-fpart-1.1.0
shrinking /nix/store/j8rxzjm14b48gnfysv1lqmvzvg4li7jm-fpart-1.1.0/bin/fpart
gzipping man pages under /nix/store/j8rxzjm14b48gnfysv1lqmvzvg4li7jm-fpart-1.1.0/share/man/
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/j8rxzjm14b48gnfysv1lqmvzvg4li7jm-fpart-1.1.0/bin
patching script interpreter paths in /nix/store/j8rxzjm14b48gnfysv1lqmvzvg4li7jm-fpart-1.1.0
/nix/store/j8rxzjm14b48gnfysv1lqmvzvg4li7jm-fpart-1.1.0/bin/fpsync: interpreter directive changed from "/bin/sh" to "/nix/store/n2hjbpkf4c0m48945ivxs3lmsczzw2rg-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/j8rxzjm14b48gnfysv1lqmvzvg4li7jm-fpart-1.1.0...
/nix/store/j8rxzjm14b48gnfysv1lqmvzvg4li7jm-fpart-1.1.0
```
