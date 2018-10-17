From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpa: 0.9.10 -> 0.10.0
Date: Wed, 17 Oct 2018 12:28:32 +0000
Message-ID: <48620.c430608387@nixpkgs.nixlore.dev>
In-Reply-To: <48620@nixpkgs.nixlore.dev>
References: <48620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48620#issuecomment-430608387
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48620&attempt_id=5ac3f0d7-5955-40fb-9f17-7dc286f0a26a)

Attempted: gpa

Partial log (click to expand)
```
 /nix/store/9qpi27nfcv411fs5nhvzhpz5irpx3j5b-coreutils-8.30/bin/install -c -m 644 gpa.png '/nix/store/f9dlc3lvwgjc7z8cwr3b193dd1408gqx-gpa-0.10.0/share/gpa'
make[2]: Leaving directory '/private/tmp/nix-build-gpa-0.10.0.drv-0/gpa-0.10.0'
make[1]: Leaving directory '/private/tmp/nix-build-gpa-0.10.0.drv-0/gpa-0.10.0'
glibPreFixupPhase
post-installation fixup
gzipping man pages under /nix/store/f9dlc3lvwgjc7z8cwr3b193dd1408gqx-gpa-0.10.0/share/man/
strip is /nix/store/53nysl8bqwxihwzs1pgwka20nf8mbvlp-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/f9dlc3lvwgjc7z8cwr3b193dd1408gqx-gpa-0.10.0/bin
patching script interpreter paths in /nix/store/f9dlc3lvwgjc7z8cwr3b193dd1408gqx-gpa-0.10.0
/nix/store/f9dlc3lvwgjc7z8cwr3b193dd1408gqx-gpa-0.10.0
```
