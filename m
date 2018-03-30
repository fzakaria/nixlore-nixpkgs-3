From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hugo: 0.32.2 -> 0.36.1
Date: Fri, 30 Mar 2018 17:20:20 +0000
Message-ID: <38131.c377574864@nixpkgs.nixlore.dev>
In-Reply-To: <38131@nixpkgs.nixlore.dev>
References: <38131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38131#issuecomment-377574864
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38131&attempt_id=d4f90a78-9f48-476e-b589-9898e2d099dc)

Attempted: hugo

Partial log (click to expand)
```
github.com/gohugoio/hugo/utils
go/src/github.com/alecthomas/chroma/regexp.go:11:2: cannot find package "github.com/dlclark/regexp2" in any of:
        /nix/store/shyj7ybdlalm3hb101dc2gqz15dk127y-go-1.9.2/share/go/src/github.com/dlclark/regexp2 (from $GOROOT)
        /build/go/src/github.com/dlclark/regexp2 (from $GOPATH)
        /nix/store/iyj0r1k0zacv0xhl9qac8x3dqpifab5r-govers-20150109-3b5f175/share/go/src/github.com/dlclark/regexp2
golang.org/x/sys/unix
github.com/fsnotify/fsnotify
github.com/gohugoio/hugo/watcher
builder for '/nix/store/6ghxbrvwxyacml08h35r4qh0lvws43pk-hugo-0.36.1.drv' failed with exit code 32
[31;1merror:[0m build of '/nix/store/6ghxbrvwxyacml08h35r4qh0lvws43pk-hugo-0.36.1.drv' failed
```
