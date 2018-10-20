From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flatbuffers: 1.8.0 -> 1.10.0
Date: Sat, 20 Oct 2018 13:31:30 +0000
Message-ID: <48521.c431582372@nixpkgs.nixlore.dev>
In-Reply-To: <48521@nixpkgs.nixlore.dev>
References: <48521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48521#issuecomment-431582372
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48521&attempt_id=77e63b9c-7aec-4dc8-8ab7-bba82faacda1)

Attempted: flatbuffers

Partial log (click to expand)
```
-- Installing: /nix/store/h8y14ddm1q8kmhzjayciz902piqazzrr-flatbuffers-1.10.0/lib/cmake/flatbuffers/FlatbuffersTargets.cmake
-- Installing: /nix/store/h8y14ddm1q8kmhzjayciz902piqazzrr-flatbuffers-1.10.0/lib/cmake/flatbuffers/FlatbuffersTargets-release.cmake
-- Installing: /nix/store/h8y14ddm1q8kmhzjayciz902piqazzrr-flatbuffers-1.10.0/bin/flatc
-- Installing: /nix/store/h8y14ddm1q8kmhzjayciz902piqazzrr-flatbuffers-1.10.0/lib/cmake/flatbuffers/FlatcTargets.cmake
-- Installing: /nix/store/h8y14ddm1q8kmhzjayciz902piqazzrr-flatbuffers-1.10.0/lib/cmake/flatbuffers/FlatcTargets-release.cmake
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/h8y14ddm1q8kmhzjayciz902piqazzrr-flatbuffers-1.10.0/lib  /nix/store/h8y14ddm1q8kmhzjayciz902piqazzrr-flatbuffers-1.10.0/bin
patching script interpreter paths in /nix/store/h8y14ddm1q8kmhzjayciz902piqazzrr-flatbuffers-1.10.0
/nix/store/h8y14ddm1q8kmhzjayciz902piqazzrr-flatbuffers-1.10.0
```
