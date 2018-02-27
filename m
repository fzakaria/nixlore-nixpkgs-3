From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] html-tidy: 5.4.0 -> 5.6.0
Date: Tue, 27 Feb 2018 02:50:29 +0000
Message-ID: <35703.c368728950@nixpkgs.nixlore.dev>
In-Reply-To: <35703@nixpkgs.nixlore.dev>
References: <35703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35703#issuecomment-368728950
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35703&attempt_id=57366ebe-b4dc-4efe-9859-96e65866c0a6)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9idavy2wphjqap2sw87ivczwq8wy7vjf-html-tidy-5.6.0
shrinking /nix/store/9idavy2wphjqap2sw87ivczwq8wy7vjf-html-tidy-5.6.0/bin/tidy
shrinking /nix/store/9idavy2wphjqap2sw87ivczwq8wy7vjf-html-tidy-5.6.0/lib/libtidy.so.5.6.0
gzipping man pages under /nix/store/9idavy2wphjqap2sw87ivczwq8wy7vjf-html-tidy-5.6.0/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/9idavy2wphjqap2sw87ivczwq8wy7vjf-html-tidy-5.6.0/lib  /nix/store/9idavy2wphjqap2sw87ivczwq8wy7vjf-html-tidy-5.6.0/bin 
patching script interpreter paths in /nix/store/9idavy2wphjqap2sw87ivczwq8wy7vjf-html-tidy-5.6.0
checking for references to /tmp/nix-build-html-tidy-5.6.0.drv-0 in /nix/store/9idavy2wphjqap2sw87ivczwq8wy7vjf-html-tidy-5.6.0...
/nix/store/9idavy2wphjqap2sw87ivczwq8wy7vjf-html-tidy-5.6.0
```
