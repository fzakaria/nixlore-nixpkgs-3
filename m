From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wcslib: 5.19.1 -> 5.20
Date: Sun, 14 Oct 2018 00:24:00 +0000
Message-ID: <48349.c429586185@nixpkgs.nixlore.dev>
In-Reply-To: <48349@nixpkgs.nixlore.dev>
References: <48349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48349#issuecomment-429586185
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48349&attempt_id=7f0546e5-f1e6-4995-99b5-146313169c2c)

Attempted: wcslib

Partial log (click to expand)
```
if [ ! -d "/nix/store/4r2h13bpkxkwq15fzjbcah6p4rlbj65q-wcslib-5.20/lib/pkgconfig" ] ; then \
     /nix/store/9qpi27nfcv411fs5nhvzhpz5irpx3j5b-coreutils-8.30/bin/install -c -d -m 775 /nix/store/4r2h13bpkxkwq15fzjbcah6p4rlbj65q-wcslib-5.20/lib/pkgconfig ; \
   fi
/nix/store/9qpi27nfcv411fs5nhvzhpz5irpx3j5b-coreutils-8.30/bin/install -c -m 444 wcslib.pc /nix/store/4r2h13bpkxkwq15fzjbcah6p4rlbj65q-wcslib-5.20/lib/pkgconfig/wcslib.pc
post-installation fixup
gzipping man pages under /nix/store/4r2h13bpkxkwq15fzjbcah6p4rlbj65q-wcslib-5.20/share/man/
strip is /nix/store/53nysl8bqwxihwzs1pgwka20nf8mbvlp-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/4r2h13bpkxkwq15fzjbcah6p4rlbj65q-wcslib-5.20/lib  /nix/store/4r2h13bpkxkwq15fzjbcah6p4rlbj65q-wcslib-5.20/bin
patching script interpreter paths in /nix/store/4r2h13bpkxkwq15fzjbcah6p4rlbj65q-wcslib-5.20
/nix/store/4r2h13bpkxkwq15fzjbcah6p4rlbj65q-wcslib-5.20
```
