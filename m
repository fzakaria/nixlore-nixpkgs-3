From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.libopenshot: 0.1.9 -> 0.2.0
Date: Wed, 04 Jul 2018 05:48:46 +0000
Message-ID: <42990.c402370298@nixpkgs.nixlore.dev>
In-Reply-To: <42990@nixpkgs.nixlore.dev>
References: <42990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42990#issuecomment-402370298
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42990&attempt_id=70cb221b-833a-4994-80a4-0710a4d9287f)

Attempted: libsForQt5.libopenshot

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/y0jqzqg4df5dn4szd6qpinhq897g8b81-libopenshot-0.2.0
shrinking /nix/store/y0jqzqg4df5dn4szd6qpinhq897g8b81-libopenshot-0.2.0/lib/python3.6/site-packages/_openshot.so
shrinking /nix/store/y0jqzqg4df5dn4szd6qpinhq897g8b81-libopenshot-0.2.0/lib/libopenshot.so.0.2.0
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/y0jqzqg4df5dn4szd6qpinhq897g8b81-libopenshot-0.2.0/lib
patching script interpreter paths in /nix/store/y0jqzqg4df5dn4szd6qpinhq897g8b81-libopenshot-0.2.0
checking for references to /build in /nix/store/y0jqzqg4df5dn4szd6qpinhq897g8b81-libopenshot-0.2.0...
postPatchMkspecs
/nix/store/y0jqzqg4df5dn4szd6qpinhq897g8b81-libopenshot-0.2.0
```
