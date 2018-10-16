From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jmol: 14.29.22 -> 14.29.26
Date: Tue, 16 Oct 2018 04:28:15 +0000
Message-ID: <48507.c430096798@nixpkgs.nixlore.dev>
In-Reply-To: <48507@nixpkgs.nixlore.dev>
References: <48507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48507#issuecomment-430096798
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48507&attempt_id=5db52fab-2b1f-46fd-b62a-db0f624eb06c)

Attempted: jmol

Partial log (click to expand)
```
  inflating: /nix/store/4sbylzcyyr0zfpp2hq203xia6s8hcgbi-jmol-14.29.26/share/jsmol/testjsv_predict.htm
  inflating: /nix/store/4sbylzcyyr0zfpp2hq203xia6s8hcgbi-jmol-14.29.26/share/jsmol/testsave.htm
  inflating: /nix/store/4sbylzcyyr0zfpp2hq203xia6s8hcgbi-jmol-14.29.26/share/jsmol/validation.htm
  inflating: /nix/store/4sbylzcyyr0zfpp2hq203xia6s8hcgbi-jmol-14.29.26/share/jsmol/vibrate.htm
post-installation fixup
strip is /nix/store/53nysl8bqwxihwzs1pgwka20nf8mbvlp-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/4sbylzcyyr0zfpp2hq203xia6s8hcgbi-jmol-14.29.26/bin
patching script interpreter paths in /nix/store/4sbylzcyyr0zfpp2hq203xia6s8hcgbi-jmol-14.29.26
/nix/store/4sbylzcyyr0zfpp2hq203xia6s8hcgbi-jmol-14.29.26/bin/jmol: interpreter directive changed from "/bin/sh" to "/nix/store/frkmk9zf3vdkdbh05hlhln8j17srj8fx-bash-4.4-p23/bin/sh"
/nix/store/4sbylzcyyr0zfpp2hq203xia6s8hcgbi-jmol-14.29.26/share/jmol/jmol.sh: interpreter directive changed from "/bin/sh" to "/nix/store/frkmk9zf3vdkdbh05hlhln8j17srj8fx-bash-4.4-p23/bin/sh"
```
