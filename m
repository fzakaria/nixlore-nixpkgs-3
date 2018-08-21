From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lensfun: 0.3.2 -> 0.3.95
Date: Tue, 21 Aug 2018 08:48:04 +0000
Message-ID: <43754.c414599835@nixpkgs.nixlore.dev>
In-Reply-To: <43754@nixpkgs.nixlore.dev>
References: <43754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43754#issuecomment-414599835
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43754&attempt_id=fa6e8b4d-b28c-458f-9655-4c7b281219fa)

Attempted: digikam

Partial log (click to expand)
```
shrinking /nix/store/b5r2igv4hmm8w5xgfsis4kp3jnmsalc2-digikam-5.9.0/lib/libdigikamgui.so.5.9.0
gzipping man pages under /nix/store/b5r2igv4hmm8w5xgfsis4kp3jnmsalc2-digikam-5.9.0/share/man/
strip is /nix/store/553rihc190vsyy8b22iqcq25a6489h8y-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/b5r2igv4hmm8w5xgfsis4kp3jnmsalc2-digikam-5.9.0/lib  /nix/store/b5r2igv4hmm8w5xgfsis4kp3jnmsalc2-digikam-5.9.0/bin
patching script interpreter paths in /nix/store/b5r2igv4hmm8w5xgfsis4kp3jnmsalc2-digikam-5.9.0
/nix/store/b5r2igv4hmm8w5xgfsis4kp3jnmsalc2-digikam-5.9.0/share/digikam/utils/digikam-camera: interpreter directive changed from "/bin/sh" to "/nix/store/79b6s2wql94lwk8dyib2jc4fq8ixl13f-bash-4.4-p23/bin/sh"
/nix/store/b5r2igv4hmm8w5xgfsis4kp3jnmsalc2-digikam-5.9.0/bin/.cleanup_digikamdb-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/79b6s2wql94lwk8dyib2jc4fq8ixl13f-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/b5r2igv4hmm8w5xgfsis4kp3jnmsalc2-digikam-5.9.0...
postPatchMkspecs
postPatchMkspecs
```
