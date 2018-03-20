From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-authenticator: 1.03 -> 1.05
Date: Tue, 20 Mar 2018 10:26:43 +0000
Message-ID: <37429.c374547239@nixpkgs.nixlore.dev>
In-Reply-To: <37429@nixpkgs.nixlore.dev>
References: <37429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37429#issuecomment-374547239
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37429&attempt_id=2634a909-3b33-49dc-9c94-2f92c3aeb69b)

Attempted: google-authenticator

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2x3i4159r9qh4fp7zgyys71b5ajy0i4l-google-authenticator-libpam-1.05
shrinking /nix/store/2x3i4159r9qh4fp7zgyys71b5ajy0i4l-google-authenticator-libpam-1.05/lib/security/pam_google_authenticator.so
shrinking /nix/store/2x3i4159r9qh4fp7zgyys71b5ajy0i4l-google-authenticator-libpam-1.05/bin/google-authenticator
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/2x3i4159r9qh4fp7zgyys71b5ajy0i4l-google-authenticator-libpam-1.05/lib  /nix/store/2x3i4159r9qh4fp7zgyys71b5ajy0i4l-google-authenticator-libpam-1.05/bin
patching script interpreter paths in /nix/store/2x3i4159r9qh4fp7zgyys71b5ajy0i4l-google-authenticator-libpam-1.05
checking for references to /build in /nix/store/2x3i4159r9qh4fp7zgyys71b5ajy0i4l-google-authenticator-libpam-1.05...
/nix/store/2x3i4159r9qh4fp7zgyys71b5ajy0i4l-google-authenticator-libpam-1.05
```
