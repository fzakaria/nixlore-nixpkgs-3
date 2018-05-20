From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poppler: 0.64.0 -> 0.65.0
Date: Sun, 20 May 2018 00:11:08 +0000
Message-ID: <40786.c390442582@nixpkgs.nixlore.dev>
In-Reply-To: <40786@nixpkgs.nixlore.dev>
References: <40786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40786#issuecomment-390442582
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40786&attempt_id=0fd836ec-9878-4cda-90bb-0cc58b662b33)

Attempted: poppler

Partial log (click to expand)
```
strip is /nix/store/8yfik687kfccisxnad42j19lfb7ij9b4-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qz29b2zg7vlzrlm4l1548qx4si305rbr-poppler-glib-0.65.0/lib
patching script interpreter paths in /nix/store/qz29b2zg7vlzrlm4l1548qx4si305rbr-poppler-glib-0.65.0
checking for references to /build in /nix/store/qz29b2zg7vlzrlm4l1548qx4si305rbr-poppler-glib-0.65.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/206sl5nij9h2bpndiwn93gn0yji3nb75-poppler-glib-0.65.0-dev
strip is /nix/store/8yfik687kfccisxnad42j19lfb7ij9b4-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/206sl5nij9h2bpndiwn93gn0yji3nb75-poppler-glib-0.65.0-dev/lib
patching script interpreter paths in /nix/store/206sl5nij9h2bpndiwn93gn0yji3nb75-poppler-glib-0.65.0-dev
checking for references to /build in /nix/store/206sl5nij9h2bpndiwn93gn0yji3nb75-poppler-glib-0.65.0-dev...
/nix/store/qz29b2zg7vlzrlm4l1548qx4si305rbr-poppler-glib-0.65.0
```
