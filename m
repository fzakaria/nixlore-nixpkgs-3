From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gsm: 1.0.14 -> 1.0.17
Date: Fri, 09 Mar 2018 00:27:37 +0000
Message-ID: <36586.c371672236@nixpkgs.nixlore.dev>
In-Reply-To: <36586@nixpkgs.nixlore.dev>
References: <36586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36586#issuecomment-371672236
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36586&attempt_id=594781d0-f82c-4253-aaa4-94874a4d8d0f)

Partial log (click to expand)
```
chmod 444 /nix/store/xmv0fv5mimwl27k362gfdg6sqj52dnbv-gsm-1.0.17/man/man3/gsm_print.3
make[1]: Leaving directory '/private/tmp/nix-build-gsm-1.0.17.drv-0/gsm-1.0-pl17'
install: Done.
post-installation fixup
moving /nix/store/xmv0fv5mimwl27k362gfdg6sqj52dnbv-gsm-1.0.17/man to /nix/store/xmv0fv5mimwl27k362gfdg6sqj52dnbv-gsm-1.0.17/share/man
gzipping man pages under /nix/store/xmv0fv5mimwl27k362gfdg6sqj52dnbv-gsm-1.0.17/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/xmv0fv5mimwl27k362gfdg6sqj52dnbv-gsm-1.0.17/lib  /nix/store/xmv0fv5mimwl27k362gfdg6sqj52dnbv-gsm-1.0.17/bin
patching script interpreter paths in /nix/store/xmv0fv5mimwl27k362gfdg6sqj52dnbv-gsm-1.0.17
/nix/store/xmv0fv5mimwl27k362gfdg6sqj52dnbv-gsm-1.0.17
```
