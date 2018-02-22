From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] packagekit: 1.1.7 -> 1.1.8 (packagekit-qt: init at 1.0.1)
Date: Thu, 22 Feb 2018 07:46:27 +0000
Message-ID: <35316.c367594301@nixpkgs.nixlore.dev>
In-Reply-To: <35316@nixpkgs.nixlore.dev>
References: <35316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35316#issuecomment-367594301
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35316&attempt_id=6ea49f79-c0cc-42b3-a097-a5d507499bda)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0fmfjbhijg7prym46p4l540h4jlvap2q-packagekit-qt-1.0.1
shrinking /nix/store/0fmfjbhijg7prym46p4l540h4jlvap2q-packagekit-qt-1.0.1/lib/libpackagekitqt5.so.1.0.1
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/0fmfjbhijg7prym46p4l540h4jlvap2q-packagekit-qt-1.0.1/lib 
patching script interpreter paths in /nix/store/0fmfjbhijg7prym46p4l540h4jlvap2q-packagekit-qt-1.0.1
checking for references to /tmp/nix-build-packagekit-qt-1.0.1.drv-0 in /nix/store/0fmfjbhijg7prym46p4l540h4jlvap2q-packagekit-qt-1.0.1...
postPatchMkspecs
/nix/store/7gvhmms5c7922zv99hg0736fhfbmffsv-packagekit-1.1.8
/nix/store/0fmfjbhijg7prym46p4l540h4jlvap2q-packagekit-qt-1.0.1
```
