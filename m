From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupg: 2.2.8 -> 2.2.9
Date: Thu, 02 Aug 2018 18:24:36 +0000
Message-ID: <43431.c410022792@nixpkgs.nixlore.dev>
In-Reply-To: <43431@nixpkgs.nixlore.dev>
References: <43431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43431#issuecomment-410022792
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43431&attempt_id=93299d1d-ca75-4e32-ae08-c672ebc69ecc)

Attempted: gnupg

Partial log (click to expand)
```
shrinking /nix/store/w6ka8gymsfhfmmfs6b4cjf1w6ph4i71q-gnupg-2.2.9/bin/gpg
shrinking /nix/store/w6ka8gymsfhfmmfs6b4cjf1w6ph4i71q-gnupg-2.2.9/bin/gpgsm
gzipping man pages under /nix/store/w6ka8gymsfhfmmfs6b4cjf1w6ph4i71q-gnupg-2.2.9/share/man/
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/w6ka8gymsfhfmmfs6b4cjf1w6ph4i71q-gnupg-2.2.9/lib  /nix/store/w6ka8gymsfhfmmfs6b4cjf1w6ph4i71q-gnupg-2.2.9/libexec  /nix/store/w6ka8gymsfhfmmfs6b4cjf1w6ph4i71q-gnupg-2.2.9/bin  /nix/store/w6ka8gymsfhfmmfs6b4cjf1w6ph4i71q-gnupg-2.2.9/sbin
patching script interpreter paths in /nix/store/w6ka8gymsfhfmmfs6b4cjf1w6ph4i71q-gnupg-2.2.9
/nix/store/w6ka8gymsfhfmmfs6b4cjf1w6ph4i71q-gnupg-2.2.9/sbin/addgnupghome: interpreter directive changed from "/bin/sh" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/sh"
/nix/store/w6ka8gymsfhfmmfs6b4cjf1w6ph4i71q-gnupg-2.2.9/sbin/applygnupgdefaults: interpreter directive changed from "/bin/sh" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/w6ka8gymsfhfmmfs6b4cjf1w6ph4i71q-gnupg-2.2.9...
moving /nix/store/w6ka8gymsfhfmmfs6b4cjf1w6ph4i71q-gnupg-2.2.9/sbin/* to /nix/store/w6ka8gymsfhfmmfs6b4cjf1w6ph4i71q-gnupg-2.2.9/bin
```
