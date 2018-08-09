From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] img2pdf init at 0.3.1
Date: Thu, 09 Aug 2018 19:08:31 +0000
Message-ID: <44833.c411864553@nixpkgs.nixlore.dev>
In-Reply-To: <44833@nixpkgs.nixlore.dev>
References: <44833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44833#issuecomment-411864553
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44833&attempt_id=8da99886-dfed-4879-abff-4f2ef662f881)

Attempted: img2pdf, pdftk

Partial log (click to expand)
```
Successfully installed img2pdf-0.3.1
/build/img2pdf-0.3.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/wf8l2w2m3rp5k1hd8y4rs0yqz8j77799-img2pdf-0.3.1
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wf8l2w2m3rp5k1hd8y4rs0yqz8j77799-img2pdf-0.3.1/lib  /nix/store/wf8l2w2m3rp5k1hd8y4rs0yqz8j77799-img2pdf-0.3.1/bin
patching script interpreter paths in /nix/store/wf8l2w2m3rp5k1hd8y4rs0yqz8j77799-img2pdf-0.3.1
checking for references to /build in /nix/store/wf8l2w2m3rp5k1hd8y4rs0yqz8j77799-img2pdf-0.3.1...
wrapping `/nix/store/wf8l2w2m3rp5k1hd8y4rs0yqz8j77799-img2pdf-0.3.1/bin/img2pdf'...
error: build of '/nix/store/a22cq7xh60i5y99j62krx22xd2w0llgg-pdftk-2.02.drv' failed
```
