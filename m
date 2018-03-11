From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gauge: 0.9.6 -> 0.9.7
Date: Sun, 11 Mar 2018 17:26:15 +0000
Message-ID: <36805.c372132653@nixpkgs.nixlore.dev>
In-Reply-To: <36805@nixpkgs.nixlore.dev>
References: <36805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36805#issuecomment-372132653
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36805&attempt_id=55855cf1-7b49-4357-821e-b252c0072ec4)

Attempted: gauge

Partial log (click to expand)
```
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/wf28zbl8b7dhj1l82fhvppgcqim12i8q-gauge-0.9.7
/nix/store/wf28zbl8b7dhj1l82fhvppgcqim12i8q-gauge-0.9.7/share/go/src/github.com/getgauge/gauge/build/mkdeb.sh: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/wf28zbl8b7dhj1l82fhvppgcqim12i8q-gauge-0.9.7/share/go/src/github.com/getgauge/gauge/build/mkrpm.sh: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/wf28zbl8b7dhj1l82fhvppgcqim12i8q-gauge-0.9.7/share/go/src/github.com/getgauge/gauge/build/package.sh: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/wf28zbl8b7dhj1l82fhvppgcqim12i8q-gauge-0.9.7/share/go/src/github.com/getgauge/gauge/build/publish_nightly_to_bintray.sh: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/wf28zbl8b7dhj1l82fhvppgcqim12i8q-gauge-0.9.7/share/go/src/github.com/getgauge/gauge/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/wf28zbl8b7dhj1l82fhvppgcqim12i8q-gauge-0.9.7/share/go/src/github.com/getgauge/gauge/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/wf28zbl8b7dhj1l82fhvppgcqim12i8q-gauge-0.9.7...
/nix/store/x34jycknn5qr8kin5r4p9khqvshwnvcm-gauge-0.9.7-bin
```
