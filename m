From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goaccess: 1.1.1 -> 1.2
Date: Thu, 08 Mar 2018 20:26:56 +0000
Message-ID: <36561.c371613578@nixpkgs.nixlore.dev>
In-Reply-To: <36561@nixpkgs.nixlore.dev>
References: <36561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36561#issuecomment-371613578
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36561&attempt_id=6e6877cd-a57c-46a2-99df-48f216b651c9)

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/l2ckfh4qi3ynq20787kdp89jj6ffawcg-goaccess-1.2
shrinking /nix/store/l2ckfh4qi3ynq20787kdp89jj6ffawcg-goaccess-1.2/bin/goaccess
gzipping man pages under /nix/store/l2ckfh4qi3ynq20787kdp89jj6ffawcg-goaccess-1.2/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/l2ckfh4qi3ynq20787kdp89jj6ffawcg-goaccess-1.2/bin
patching script interpreter paths in /nix/store/l2ckfh4qi3ynq20787kdp89jj6ffawcg-goaccess-1.2
checking for references to /build in /nix/store/l2ckfh4qi3ynq20787kdp89jj6ffawcg-goaccess-1.2...
/nix/store/l2ckfh4qi3ynq20787kdp89jj6ffawcg-goaccess-1.2
```
