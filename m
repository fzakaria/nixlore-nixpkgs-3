From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gsm: 1.0.17 -> 1.0.18
Date: Mon, 07 May 2018 11:10:05 +0000
Message-ID: <40107.c387032914@nixpkgs.nixlore.dev>
In-Reply-To: <40107@nixpkgs.nixlore.dev>
References: <40107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40107#issuecomment-387032914
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40107&attempt_id=57ac8aba-33de-40a8-91d3-701c80f8bd7b)

Attempted: gsm

Partial log (click to expand)
```
shrinking /nix/store/99q2w40pn8n5mihvg5ar9jwlzafpp9gl-gsm-1.0.18/bin/tcat
shrinking /nix/store/99q2w40pn8n5mihvg5ar9jwlzafpp9gl-gsm-1.0.18/bin/untoast
shrinking /nix/store/99q2w40pn8n5mihvg5ar9jwlzafpp9gl-gsm-1.0.18/bin/toast
shrinking /nix/store/99q2w40pn8n5mihvg5ar9jwlzafpp9gl-gsm-1.0.18/lib/libgsm.so
gzipping man pages under /nix/store/99q2w40pn8n5mihvg5ar9jwlzafpp9gl-gsm-1.0.18/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/99q2w40pn8n5mihvg5ar9jwlzafpp9gl-gsm-1.0.18/lib  /nix/store/99q2w40pn8n5mihvg5ar9jwlzafpp9gl-gsm-1.0.18/bin
patching script interpreter paths in /nix/store/99q2w40pn8n5mihvg5ar9jwlzafpp9gl-gsm-1.0.18
checking for references to /build in /nix/store/99q2w40pn8n5mihvg5ar9jwlzafpp9gl-gsm-1.0.18...
/nix/store/99q2w40pn8n5mihvg5ar9jwlzafpp9gl-gsm-1.0.18
```
