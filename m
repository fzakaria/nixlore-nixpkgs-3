From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] img2pdf init at 0.3.1
Date: Thu, 09 Aug 2018 19:07:21 +0000
Message-ID: <44833.c411864212@nixpkgs.nixlore.dev>
In-Reply-To: <44833@nixpkgs.nixlore.dev>
References: <44833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44833#issuecomment-411864212
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44833&attempt_id=8844e1b9-1271-420f-b3df-dd361e860e85)

Attempted: img2pdf, pdftk

Partial log (click to expand)
```
/build/img2pdf-0.3.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/c4hsi0811jkln1xmw3gr4dy1p3wflp2q-img2pdf-0.3.1
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/c4hsi0811jkln1xmw3gr4dy1p3wflp2q-img2pdf-0.3.1/lib  /nix/store/c4hsi0811jkln1xmw3gr4dy1p3wflp2q-img2pdf-0.3.1/bin
patching script interpreter paths in /nix/store/c4hsi0811jkln1xmw3gr4dy1p3wflp2q-img2pdf-0.3.1
checking for references to /build in /nix/store/c4hsi0811jkln1xmw3gr4dy1p3wflp2q-img2pdf-0.3.1...
wrapping `/nix/store/c4hsi0811jkln1xmw3gr4dy1p3wflp2q-img2pdf-0.3.1/bin/img2pdf'...
/nix/store/c4hsi0811jkln1xmw3gr4dy1p3wflp2q-img2pdf-0.3.1
/nix/store/y2h57abqcf4i738hplp74d7793vsxrxx-pdftk-2.02
```
