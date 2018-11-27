From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mutt/neomutt: work around S/MIME issues with `application/pgp-encrypted`
Date: Tue, 27 Nov 2018 21:52:21 +0000
Message-ID: <50927.c442231110@nixpkgs.nixlore.dev>
In-Reply-To: <50927@nixpkgs.nixlore.dev>
References: <50927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50927#issuecomment-442231110
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50927&attempt_id=70125bf9-d22c-4190-a422-f5db218c06f9)

Attempted: neomutt

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/nvk18kfi04h3al08zsgwk6ch9x2lz6ml-neomutt-20180716/libexec  /nix/store/nvk18kfi04h3al08zsgwk6ch9x2lz6ml-neomutt-20180716/bin
patching script interpreter paths in /nix/store/nvk18kfi04h3al08zsgwk6ch9x2lz6ml-neomutt-20180716
/nix/store/nvk18kfi04h3al08zsgwk6ch9x2lz6ml-neomutt-20180716/share/doc/neomutt/keybase/pgpverify.sh: interpreter directive changed from "/bin/sh" to "/nix/store/yal8k8rgbaj8p9vi08q1kh21ls0ndq95-bash-4.4-p23/bin/sh"
/nix/store/nvk18kfi04h3al08zsgwk6ch9x2lz6ml-neomutt-20180716/share/doc/neomutt/keybase/install.sh: interpreter directive changed from "/bin/sh" to "/nix/store/yal8k8rgbaj8p9vi08q1kh21ls0ndq95-bash-4.4-p23/bin/sh"
/nix/store/nvk18kfi04h3al08zsgwk6ch9x2lz6ml-neomutt-20180716/share/doc/neomutt/keybase/decrypt.sh: interpreter directive changed from "/bin/sh" to "/nix/store/yal8k8rgbaj8p9vi08q1kh21ls0ndq95-bash-4.4-p23/bin/sh"
/nix/store/nvk18kfi04h3al08zsgwk6ch9x2lz6ml-neomutt-20180716/share/doc/neomutt/keybase/verify.sh: interpreter directive changed from "/bin/sh" to "/nix/store/yal8k8rgbaj8p9vi08q1kh21ls0ndq95-bash-4.4-p23/bin/sh"
/nix/store/nvk18kfi04h3al08zsgwk6ch9x2lz6ml-neomutt-20180716/share/doc/neomutt/keybase/pgpdecrypt.sh: interpreter directive changed from "/bin/sh" to "/nix/store/yal8k8rgbaj8p9vi08q1kh21ls0ndq95-bash-4.4-p23/bin/sh"
/nix/store/nvk18kfi04h3al08zsgwk6ch9x2lz6ml-neomutt-20180716/libexec/neomutt/smime_keys: interpreter directive changed from " /usr/bin/perl -w" to "/nix/store/svqh993szsgi152vywx5ybyh1k22l5j1-perl-5.28.0/bin/perl -w"
checking for references to /build in /nix/store/nvk18kfi04h3al08zsgwk6ch9x2lz6ml-neomutt-20180716...
/nix/store/nvk18kfi04h3al08zsgwk6ch9x2lz6ml-neomutt-20180716
```
