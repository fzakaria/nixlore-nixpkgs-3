From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.nibabel: 2.3.0 -> 2.3.1
Date: Fri, 09 Nov 2018 04:16:49 +0000
Message-ID: <49976.c437244886@nixpkgs.nixlore.dev>
In-Reply-To: <49976@nixpkgs.nixlore.dev>
References: <49976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49976#issuecomment-437244886
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49976&attempt_id=6b79c96a-44a6-412a-9b1d-ec73e937c9bb)

Attempted: python36Packages.nibabel

Partial log (click to expand)
```
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/w50yda0djw4z17v325g8jfyrq1gl733j-python3.6-nibabel-2.3.1/lib  /nix/store/w50yda0djw4z17v325g8jfyrq1gl733j-python3.6-nibabel-2.3.1/bin
patching script interpreter paths in /nix/store/w50yda0djw4z17v325g8jfyrq1gl733j-python3.6-nibabel-2.3.1
wrapping `/nix/store/w50yda0djw4z17v325g8jfyrq1gl733j-python3.6-nibabel-2.3.1/bin/nib-dicomfs'...
wrapping `/nix/store/w50yda0djw4z17v325g8jfyrq1gl733j-python3.6-nibabel-2.3.1/bin/nib-diff'...
wrapping `/nix/store/w50yda0djw4z17v325g8jfyrq1gl733j-python3.6-nibabel-2.3.1/bin/nib-ls'...
wrapping `/nix/store/w50yda0djw4z17v325g8jfyrq1gl733j-python3.6-nibabel-2.3.1/bin/nib-nifti-dx'...
wrapping `/nix/store/w50yda0djw4z17v325g8jfyrq1gl733j-python3.6-nibabel-2.3.1/bin/nib-tck2trk'...
wrapping `/nix/store/w50yda0djw4z17v325g8jfyrq1gl733j-python3.6-nibabel-2.3.1/bin/nib-trk2tck'...
wrapping `/nix/store/w50yda0djw4z17v325g8jfyrq1gl733j-python3.6-nibabel-2.3.1/bin/parrec2nii'...
```
