From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam_u2f: 1.0.5 -> 1.0.6
Date: Mon, 30 Apr 2018 21:09:20 +0000
Message-ID: <39751.c385529615@nixpkgs.nixlore.dev>
In-Reply-To: <39751@nixpkgs.nixlore.dev>
References: <39751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39751#issuecomment-385529615
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39751&attempt_id=cd86d315-0f1c-4ab6-a1c4-e8368a404fa4)

Attempted: pam_u2f

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2n114jr1wfkl1n9cib3698mrzq0hsdic-pam_u2f-1.0.6
shrinking /nix/store/2n114jr1wfkl1n9cib3698mrzq0hsdic-pam_u2f-1.0.6/bin/pamu2fcfg
shrinking /nix/store/2n114jr1wfkl1n9cib3698mrzq0hsdic-pam_u2f-1.0.6/lib/security/pam_u2f.so
gzipping man pages under /nix/store/2n114jr1wfkl1n9cib3698mrzq0hsdic-pam_u2f-1.0.6/share/man/
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2n114jr1wfkl1n9cib3698mrzq0hsdic-pam_u2f-1.0.6/lib  /nix/store/2n114jr1wfkl1n9cib3698mrzq0hsdic-pam_u2f-1.0.6/bin
patching script interpreter paths in /nix/store/2n114jr1wfkl1n9cib3698mrzq0hsdic-pam_u2f-1.0.6
checking for references to /build in /nix/store/2n114jr1wfkl1n9cib3698mrzq0hsdic-pam_u2f-1.0.6...
/nix/store/2n114jr1wfkl1n9cib3698mrzq0hsdic-pam_u2f-1.0.6
```
