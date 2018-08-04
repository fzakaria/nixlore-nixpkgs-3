From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.Apache-AuthCookie: init at 3.27
Date: Sat, 04 Aug 2018 11:18:56 +0000
Message-ID: <44437.c410442569@nixpkgs.nixlore.dev>
In-Reply-To: <44437@nixpkgs.nixlore.dev>
References: <44437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44437#issuecomment-410442569
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44437&attempt_id=0a6ac815-5638-4189-98d6-0a323e29c189)

Attempted: perlPackages.ApacheAuthCookie

Partial log (click to expand)
```
post-installation fixup
Moving /nix/store/in8sz1i4d66y8xgyam78q1w3xhz0gv34-perl-Apache-AuthCookie-3.27/share/man/man3 to /nix/store/2gxm4xvaxfrsaxmq1kl9rwspfkyvz2w1-perl-Apache-AuthCookie-3.27-devdoc/share/man/man3
Removing empty /nix/store/in8sz1i4d66y8xgyam78q1w3xhz0gv34-perl-Apache-AuthCookie-3.27/share/man/ and (possibly) its parents
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/in8sz1i4d66y8xgyam78q1w3xhz0gv34-perl-Apache-AuthCookie-3.27/lib
patching script interpreter paths in /nix/store/in8sz1i4d66y8xgyam78q1w3xhz0gv34-perl-Apache-AuthCookie-3.27
gzipping man pages under /nix/store/2gxm4xvaxfrsaxmq1kl9rwspfkyvz2w1-perl-Apache-AuthCookie-3.27-devdoc/share/man/
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/2gxm4xvaxfrsaxmq1kl9rwspfkyvz2w1-perl-Apache-AuthCookie-3.27-devdoc
/nix/store/in8sz1i4d66y8xgyam78q1w3xhz0gv34-perl-Apache-AuthCookie-3.27
```
