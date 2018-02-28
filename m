From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picard: 1.4 -> 1.4.2
Date: Wed, 28 Feb 2018 02:58:24 +0000
Message-ID: <35962.c369104962@nixpkgs.nixlore.dev>
In-Reply-To: <35962@nixpkgs.nixlore.dev>
References: <35962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35962#issuecomment-369104962
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35962&attempt_id=0cbf6b93-77fd-4990-95e4-8fb5342a318b)

Partial log (click to expand)
```
copying build/locale/gl/LC_MESSAGES/picard-attributes.mo -> /nix/store/qi3f0w0hbwajdys4r22g2hhfkcx8bm4d-picard-1.4.2/share/locale/gl/LC_MESSAGES
copying build/locale/gl/LC_MESSAGES/picard.mo -> /nix/store/qi3f0w0hbwajdys4r22g2hhfkcx8bm4d-picard-1.4.2/share/locale/gl/LC_MESSAGES
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qi3f0w0hbwajdys4r22g2hhfkcx8bm4d-picard-1.4.2
shrinking /nix/store/qi3f0w0hbwajdys4r22g2hhfkcx8bm4d-picard-1.4.2/lib/python2.7/site-packages/picard/util/astrcmp.so
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/qi3f0w0hbwajdys4r22g2hhfkcx8bm4d-picard-1.4.2/lib  /nix/store/qi3f0w0hbwajdys4r22g2hhfkcx8bm4d-picard-1.4.2/bin 
patching script interpreter paths in /nix/store/qi3f0w0hbwajdys4r22g2hhfkcx8bm4d-picard-1.4.2
checking for references to /tmp/nix-build-picard-1.4.2.drv-0 in /nix/store/qi3f0w0hbwajdys4r22g2hhfkcx8bm4d-picard-1.4.2...
wrapping `/nix/store/qi3f0w0hbwajdys4r22g2hhfkcx8bm4d-picard-1.4.2/bin/picard'...
```
