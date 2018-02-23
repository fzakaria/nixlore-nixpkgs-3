From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oath-toolkit: Switch over to git branch (GCC7 fix)
Date: Fri, 23 Feb 2018 10:52:19 +0000
Message-ID: <35389.c367976627@nixpkgs.nixlore.dev>
In-Reply-To: <35389@nixpkgs.nixlore.dev>
References: <35389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35389#issuecomment-367976627
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35389&attempt_id=27c0b7c6-1916-4206-a13d-3daed5d00ecf)

Partial log (click to expand)
```
make[3]: Nothing to be done for 'install-data-am'.
make[3]: Leaving directory '/private/tmp/nix-build-oath-toolkit-2.6.2.drv-0/oath-toolkit-0dffdec'
make[2]: Leaving directory '/private/tmp/nix-build-oath-toolkit-2.6.2.drv-0/oath-toolkit-0dffdec'
make[1]: Leaving directory '/private/tmp/nix-build-oath-toolkit-2.6.2.drv-0/oath-toolkit-0dffdec'
post-installation fixup
gzipping man pages under /nix/store/rapaf8jknfsai377q7w65bh1msc1nv26-oath-toolkit-2.6.2/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/rapaf8jknfsai377q7w65bh1msc1nv26-oath-toolkit-2.6.2/lib  /nix/store/rapaf8jknfsai377q7w65bh1msc1nv26-oath-toolkit-2.6.2/bin
patching script interpreter paths in /nix/store/rapaf8jknfsai377q7w65bh1msc1nv26-oath-toolkit-2.6.2
/nix/store/rapaf8jknfsai377q7w65bh1msc1nv26-oath-toolkit-2.6.2
```
