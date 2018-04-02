From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbcl: 1.4.4 -> 1.4.6
Date: Mon, 02 Apr 2018 15:47:04 +0000
Message-ID: <38338.c377960062@nixpkgs.nixlore.dev>
In-Reply-To: <38338@nixpkgs.nixlore.dev>
References: <38338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38338#issuecomment-377960062
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38338&attempt_id=3e591921-f4fb-42dd-9ad5-9fa7615a7e52)

Attempted: maxima

The following builds were skipped because they don't evaluate on x86_64-darwin: lispPackages.iolib

Partial log (click to expand)
```
post-installation fixup
gzipping man pages under /nix/store/wpmyzq52vchzr8wppax2ywp3b0pzvrkm-maxima-5.41.0/share/man/
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/wpmyzq52vchzr8wppax2ywp3b0pzvrkm-maxima-5.41.0/lib  /nix/store/wpmyzq52vchzr8wppax2ywp3b0pzvrkm-maxima-5.41.0/libexec  /nix/store/wpmyzq52vchzr8wppax2ywp3b0pzvrkm-maxima-5.41.0/bin
patching script interpreter paths in /nix/store/wpmyzq52vchzr8wppax2ywp3b0pzvrkm-maxima-5.41.0
/nix/store/wpmyzq52vchzr8wppax2ywp3b0pzvrkm-maxima-5.41.0/bin/.maxima-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/sh"
/nix/store/wpmyzq52vchzr8wppax2ywp3b0pzvrkm-maxima-5.41.0/bin/.rmaxima-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/sh"
/nix/store/wpmyzq52vchzr8wppax2ywp3b0pzvrkm-maxima-5.41.0/bin/.xmaxima-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/sh"
/nix/store/wpmyzq52vchzr8wppax2ywp3b0pzvrkm-maxima-5.41.0/libexec/maxima/5.41.0/mgnuplot: interpreter directive changed from "/bin/sh" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/sh"
/nix/store/wpmyzq52vchzr8wppax2ywp3b0pzvrkm-maxima-5.41.0
```
