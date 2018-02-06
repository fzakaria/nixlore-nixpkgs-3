From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dump1090: fix html path
Date: Tue, 06 Feb 2018 21:15:27 +0000
Message-ID: <33255.c363566862@nixpkgs.nixlore.dev>
In-Reply-To: <33255@nixpkgs.nixlore.dev>
References: <33255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33255#issuecomment-363566862
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.33255&attempt_id=none)

Partial log (click to expand)
```
'public_html/style.css' -> '/nix/store/982wnjs8dy6f73v718w4p6m4q52fa9zx-dump1090-2014-10-31/share/dump1090/style.css'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/982wnjs8dy6f73v718w4p6m4q52fa9zx-dump1090-2014-10-31
shrinking /nix/store/982wnjs8dy6f73v718w4p6m4q52fa9zx-dump1090-2014-10-31/bin/dump1090
shrinking /nix/store/982wnjs8dy6f73v718w4p6m4q52fa9zx-dump1090-2014-10-31/bin/view1090
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/982wnjs8dy6f73v718w4p6m4q52fa9zx-dump1090-2014-10-31/bin 
patching script interpreter paths in /nix/store/982wnjs8dy6f73v718w4p6m4q52fa9zx-dump1090-2014-10-31
checking for references to /tmp/nix-build-dump1090-2014-10-31.drv-0 in /nix/store/982wnjs8dy6f73v718w4p6m4q52fa9zx-dump1090-2014-10-31...
/nix/store/982wnjs8dy6f73v718w4p6m4q52fa9zx-dump1090-2014-10-31
```
