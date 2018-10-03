From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shotcut: 18.09.16 -> 18.10.01
Date: Wed, 03 Oct 2018 10:28:10 +0000
Message-ID: <47729.c426586668@nixpkgs.nixlore.dev>
In-Reply-To: <47729@nixpkgs.nixlore.dev>
References: <47729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47729#issuecomment-426586668
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47729&attempt_id=1869b986-521c-49c5-b728-980515dd2537)

Attempted: shotcut

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/cgl1ncx3h9y1zqsxsbmr81skvk6g12ph-shotcut-18.10.01
shrinking /nix/store/cgl1ncx3h9y1zqsxsbmr81skvk6g12ph-shotcut-18.10.01/bin/.shotcut-wrapped
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cgl1ncx3h9y1zqsxsbmr81skvk6g12ph-shotcut-18.10.01/bin
patching script interpreter paths in /nix/store/cgl1ncx3h9y1zqsxsbmr81skvk6g12ph-shotcut-18.10.01
/nix/store/cgl1ncx3h9y1zqsxsbmr81skvk6g12ph-shotcut-18.10.01/share/shotcut/qml/export-edl/rebuild.sh: interpreter directive changed from "/bin/sh" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/cgl1ncx3h9y1zqsxsbmr81skvk6g12ph-shotcut-18.10.01...
postPatchMkspecs
postPatchMkspecs
/nix/store/cgl1ncx3h9y1zqsxsbmr81skvk6g12ph-shotcut-18.10.01
```
