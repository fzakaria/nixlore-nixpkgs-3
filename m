From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cntlm: add support for darwin
Date: Mon, 23 Jul 2018 12:54:21 +0000
Message-ID: <43993.c407047811@nixpkgs.nixlore.dev>
In-Reply-To: <43993@nixpkgs.nixlore.dev>
References: <43993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43993#issuecomment-407047811
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43993&attempt_id=950713b7-a1bb-4156-9a89-9c692014a54a)

Attempted: cntlm

Partial log (click to expand)
```
post-installation fixup
moving /nix/store/x22dqq64yp17mf659fs0dvbf4140rr4l-cntlm-0.92.3/man to /nix/store/x22dqq64yp17mf659fs0dvbf4140rr4l-cntlm-0.92.3/share/man
shrinking RPATHs of ELF executables and libraries in /nix/store/x22dqq64yp17mf659fs0dvbf4140rr4l-cntlm-0.92.3
shrinking /nix/store/x22dqq64yp17mf659fs0dvbf4140rr4l-cntlm-0.92.3/bin/cntlm
gzipping man pages under /nix/store/x22dqq64yp17mf659fs0dvbf4140rr4l-cntlm-0.92.3/share/man/
strip is /nix/store/h0nc84ybvb8g724fwysvcghh1675wjli-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/x22dqq64yp17mf659fs0dvbf4140rr4l-cntlm-0.92.3/bin
patching script interpreter paths in /nix/store/x22dqq64yp17mf659fs0dvbf4140rr4l-cntlm-0.92.3
checking for references to /build in /nix/store/x22dqq64yp17mf659fs0dvbf4140rr4l-cntlm-0.92.3...
/nix/store/x22dqq64yp17mf659fs0dvbf4140rr4l-cntlm-0.92.3
```
