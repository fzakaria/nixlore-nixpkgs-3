From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freetds: 1.00.91 -> 1.00.94
Date: Fri, 17 Aug 2018 10:28:13 +0000
Message-ID: <45234.c413824746@nixpkgs.nixlore.dev>
In-Reply-To: <45234@nixpkgs.nixlore.dev>
References: <45234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45234#issuecomment-413824746
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45234&attempt_id=acf7a035-8eb8-408e-9690-5acddb87674e)

Attempted: freetds

Partial log (click to expand)
```
shrinking /nix/store/1axni7j3wqvqj8nlvmjclb3dy79la4vk-freetds-1.00.94/bin/bsqldb
shrinking /nix/store/1axni7j3wqvqj8nlvmjclb3dy79la4vk-freetds-1.00.94/bin/tdspool
shrinking /nix/store/1axni7j3wqvqj8nlvmjclb3dy79la4vk-freetds-1.00.94/bin/freebcp
gzipping man pages under /nix/store/1axni7j3wqvqj8nlvmjclb3dy79la4vk-freetds-1.00.94/share/man/
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1axni7j3wqvqj8nlvmjclb3dy79la4vk-freetds-1.00.94/lib  /nix/store/1axni7j3wqvqj8nlvmjclb3dy79la4vk-freetds-1.00.94/bin
patching script interpreter paths in /nix/store/1axni7j3wqvqj8nlvmjclb3dy79la4vk-freetds-1.00.94
/nix/store/1axni7j3wqvqj8nlvmjclb3dy79la4vk-freetds-1.00.94/bin/osql: interpreter directive changed from " /bin/sh" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/1axni7j3wqvqj8nlvmjclb3dy79la4vk-freetds-1.00.94...
/nix/store/1axni7j3wqvqj8nlvmjclb3dy79la4vk-freetds-1.00.94
```
