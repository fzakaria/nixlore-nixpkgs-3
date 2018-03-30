From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gst-rtsp-server: Init at 1.12.3
Date: Fri, 30 Mar 2018 17:59:21 +0000
Message-ID: <37780.c377583573@nixpkgs.nixlore.dev>
In-Reply-To: <37780@nixpkgs.nixlore.dev>
References: <37780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37780#issuecomment-377583573
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37780&attempt_id=1f7b28c1-9963-4f68-bfe0-02e7651e7a04)

Attempted: gst_all_1.gst-rtsp-server

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
Patching '/nix/store/q2sdq307rbllajjqqbhwc87npg0y4fjq-gst-rtsp-server-1.12.3-dev/lib/pkgconfig/gstreamer-rtsp-server-1.0.pc' includedir to output /nix/store/q2sdq307rbllajjqqbhwc87npg0y4fjq-gst-rtsp-server-1.12.3-dev
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/y1yjqqpdp55q77cvr5ckvycq2yp0h5am-gst-rtsp-server-1.12.3/lib
patching script interpreter paths in /nix/store/y1yjqqpdp55q77cvr5ckvycq2yp0h5am-gst-rtsp-server-1.12.3
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/q2sdq307rbllajjqqbhwc87npg0y4fjq-gst-rtsp-server-1.12.3-dev/lib
patching script interpreter paths in /nix/store/q2sdq307rbllajjqqbhwc87npg0y4fjq-gst-rtsp-server-1.12.3-dev
/nix/store/y1yjqqpdp55q77cvr5ckvycq2yp0h5am-gst-rtsp-server-1.12.3
```
