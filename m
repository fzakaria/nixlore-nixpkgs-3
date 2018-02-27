From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpdas: 0.4.4 -> 0.4.5
Date: Tue, 27 Feb 2018 15:27:47 +0000
Message-ID: <35876.c368916070@nixpkgs.nixlore.dev>
In-Reply-To: <35876@nixpkgs.nixlore.dev>
References: <35876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35876#issuecomment-368916070
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35876&attempt_id=39e08a15-7be3-4f67-9e40-cd4b80931a7e)

Partial log (click to expand)
```
install -d /nix/store/z03lln2vq6lrincyjbgfyk6rwjd34q74-mpdas-0.4.5/man/man1
install -m 755 mpdas /nix/store/z03lln2vq6lrincyjbgfyk6rwjd34q74-mpdas-0.4.5/bin
install -m 644 mpdas.1 /nix/store/z03lln2vq6lrincyjbgfyk6rwjd34q74-mpdas-0.4.5/man/man1/mpdas.1
post-installation fixup
moving /nix/store/z03lln2vq6lrincyjbgfyk6rwjd34q74-mpdas-0.4.5/man to /nix/store/z03lln2vq6lrincyjbgfyk6rwjd34q74-mpdas-0.4.5/share/man
gzipping man pages under /nix/store/z03lln2vq6lrincyjbgfyk6rwjd34q74-mpdas-0.4.5/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/z03lln2vq6lrincyjbgfyk6rwjd34q74-mpdas-0.4.5/bin
patching script interpreter paths in /nix/store/z03lln2vq6lrincyjbgfyk6rwjd34q74-mpdas-0.4.5
/nix/store/z03lln2vq6lrincyjbgfyk6rwjd34q74-mpdas-0.4.5
```
