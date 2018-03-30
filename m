From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gst-rtsp-server: Init at 1.12.3
Date: Fri, 30 Mar 2018 17:58:46 +0000
Message-ID: <37780.c377583427@nixpkgs.nixlore.dev>
In-Reply-To: <37780@nixpkgs.nixlore.dev>
References: <37780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37780#issuecomment-377583427
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37780&attempt_id=21995777-db00-444b-90fb-972d58afcaae)

Attempted: gst_all_1.gst-rtsp-server

Partial log (click to expand)
```
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/8b3flh3l8i178j90l9c8w0girmpv26j9-gst-rtsp-server-1.12.3/lib
patching script interpreter paths in /nix/store/8b3flh3l8i178j90l9c8w0girmpv26j9-gst-rtsp-server-1.12.3
checking for references to /tmp/nix-build-gst-rtsp-server-1.12.3.drv-0 in /nix/store/8b3flh3l8i178j90l9c8w0girmpv26j9-gst-rtsp-server-1.12.3...
shrinking RPATHs of ELF executables and libraries in /nix/store/p3p9p648p5rfc0jrm4w0xvb23wqnr33j-gst-rtsp-server-1.12.3-dev
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/p3p9p648p5rfc0jrm4w0xvb23wqnr33j-gst-rtsp-server-1.12.3-dev/lib
/nix/store/8b3flh3l8i178j90l9c8w0girmpv26j9-gst-rtsp-server-1.12.3
patching script interpreter paths in /nix/store/p3p9p648p5rfc0jrm4w0xvb23wqnr33j-gst-rtsp-server-1.12.3-dev
checking for references to /tmp/nix-build-gst-rtsp-server-1.12.3.drv-0 in /nix/store/p3p9p648p5rfc0jrm4w0xvb23wqnr33j-gst-rtsp-server-1.12.3-dev...
```
