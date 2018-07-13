From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musescore: 2.3 -> 2.3.1
Date: Fri, 13 Jul 2018 08:12:37 +0000
Message-ID: <43464.c404760726@nixpkgs.nixlore.dev>
In-Reply-To: <43464@nixpkgs.nixlore.dev>
References: <43464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43464#issuecomment-404760726
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43464&attempt_id=e245b540-0f7d-4d0a-858e-29fa83c4574e)

Attempted: musescore

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/lcnq7v6j34zpxymhq8m6318zv0xviyzx-musescore-2.3.1
shrinking /nix/store/lcnq7v6j34zpxymhq8m6318zv0xviyzx-musescore-2.3.1/bin/mscore
gzipping man pages under /nix/store/lcnq7v6j34zpxymhq8m6318zv0xviyzx-musescore-2.3.1/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lcnq7v6j34zpxymhq8m6318zv0xviyzx-musescore-2.3.1/bin
patching script interpreter paths in /nix/store/lcnq7v6j34zpxymhq8m6318zv0xviyzx-musescore-2.3.1
checking for references to /build in /nix/store/lcnq7v6j34zpxymhq8m6318zv0xviyzx-musescore-2.3.1...
postPatchMkspecs
/nix/store/lcnq7v6j34zpxymhq8m6318zv0xviyzx-musescore-2.3.1
```
