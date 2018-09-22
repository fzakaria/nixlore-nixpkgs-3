From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dvtm: refactor (fix on darwin)
Date: Sat, 22 Sep 2018 14:10:34 +0000
Message-ID: <47103.c423746822@nixpkgs.nixlore.dev>
In-Reply-To: <47103@nixpkgs.nixlore.dev>
References: <47103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47103#issuecomment-423746822
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47103&attempt_id=556554e3-e7bc-4d72-8d7a-f0cb7131f00f)

Attempted: dvtm

Partial log (click to expand)
```
installing manual page to /nix/store/pmscfp4vvlh9za7n26ifvx9f1vh7apr4-dvtm-0.15/share/man/man1
installing terminfo description
2 entries written to /nix/store/pmscfp4vvlh9za7n26ifvx9f1vh7apr4-dvtm-0.15/share/terminfo
post-installation fixup
gzipping man pages under /nix/store/pmscfp4vvlh9za7n26ifvx9f1vh7apr4-dvtm-0.15/share/man/
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/pmscfp4vvlh9za7n26ifvx9f1vh7apr4-dvtm-0.15/bin
patching script interpreter paths in /nix/store/pmscfp4vvlh9za7n26ifvx9f1vh7apr4-dvtm-0.15
/nix/store/pmscfp4vvlh9za7n26ifvx9f1vh7apr4-dvtm-0.15/bin/dvtm-status: interpreter directive changed from "/bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
/nix/store/pmscfp4vvlh9za7n26ifvx9f1vh7apr4-dvtm-0.15
```
