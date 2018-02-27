From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgme: 0.6.1 -> 0.6.2
Date: Tue, 27 Feb 2018 07:28:19 +0000
Message-ID: <35771.c368772584@nixpkgs.nixlore.dev>
In-Reply-To: <35771@nixpkgs.nixlore.dev>
References: <35771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35771#issuecomment-368772584
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35771&attempt_id=246331ac-193b-4bf8-af7c-b84fad66861b)

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/hw6xsig2k0ha3jlbkipjbcs06ywrsgvx-gst-plugins-bad-1.12.3/lib
patching script interpreter paths in /nix/store/hw6xsig2k0ha3jlbkipjbcs06ywrsgvx-gst-plugins-bad-1.12.3
checking for references to /build in /nix/store/hw6xsig2k0ha3jlbkipjbcs06ywrsgvx-gst-plugins-bad-1.12.3...
shrinking RPATHs of ELF executables and libraries in /nix/store/m9bgxkib3k7n16ddh7synxgshixnm6v6-gst-plugins-bad-1.12.3-dev
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/m9bgxkib3k7n16ddh7synxgshixnm6v6-gst-plugins-bad-1.12.3-dev/lib
patching script interpreter paths in /nix/store/m9bgxkib3k7n16ddh7synxgshixnm6v6-gst-plugins-bad-1.12.3-dev
checking for references to /build in /nix/store/m9bgxkib3k7n16ddh7synxgshixnm6v6-gst-plugins-bad-1.12.3-dev...
/nix/store/8m1dw3p75rpqdccq3nisbals4fyhndf8-libgme-0.6.2
/nix/store/hw6xsig2k0ha3jlbkipjbcs06ywrsgvx-gst-plugins-bad-1.12.3
```
