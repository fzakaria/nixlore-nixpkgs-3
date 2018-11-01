From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libid3tag: patch CVE-2017-11550 and CVE-2017-11551
Date: Thu, 01 Nov 2018 13:47:02 +0000
Message-ID: <49585.c435045745@nixpkgs.nixlore.dev>
In-Reply-To: <49585@nixpkgs.nixlore.dev>
References: <49585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49585#issuecomment-435045745
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49585&attempt_id=22a5b726-f9aa-4f07-977a-daa490e15a77)

Attempted: libid3tag, minidlna

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/wp2shvysdh1ngv5faqjacn1y3i4psw69-minidlna-1.2.1
shrinking /nix/store/wp2shvysdh1ngv5faqjacn1y3i4psw69-minidlna-1.2.1/sbin/minidlnad
gzipping man pages under /nix/store/wp2shvysdh1ngv5faqjacn1y3i4psw69-minidlna-1.2.1/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wp2shvysdh1ngv5faqjacn1y3i4psw69-minidlna-1.2.1/sbin
patching script interpreter paths in /nix/store/wp2shvysdh1ngv5faqjacn1y3i4psw69-minidlna-1.2.1
checking for references to /build in /nix/store/wp2shvysdh1ngv5faqjacn1y3i4psw69-minidlna-1.2.1...
moving /nix/store/wp2shvysdh1ngv5faqjacn1y3i4psw69-minidlna-1.2.1/sbin/* to /nix/store/wp2shvysdh1ngv5faqjacn1y3i4psw69-minidlna-1.2.1/bin
/nix/store/vhsid9736vi5af84cjilx17lz1vsik0v-libid3tag-0.15.1b
/nix/store/wp2shvysdh1ngv5faqjacn1y3i4psw69-minidlna-1.2.1
```
