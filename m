From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hugo: 0.32.2 -> 0.36.1
Date: Fri, 30 Mar 2018 17:41:56 +0000
Message-ID: <38131.c377579552@nixpkgs.nixlore.dev>
In-Reply-To: <38131@nixpkgs.nixlore.dev>
References: <38131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38131#issuecomment-377579552
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38131&attempt_id=d53b8086-ecfb-45ea-8d41-5dc370412db0)

Attempted: hugo

Partial log (click to expand)
```
        /nix/store/ar59s225ygs3vyqwgm2a417d6rp3h773-go-1.9.2/share/go/src/github.com/dlclark/regexp2 (from $GOROOT)
        /private/tmp/nix-build-hugo-0.36.1.drv-0/go/src/github.com/dlclark/regexp2 (from $GOPATH)
        /nix/store/azkmi5zrr77f13n6iw4iv8kwrja44p9l-govers-20150109-3b5f175/share/go/src/github.com/dlclark/regexp2
github.com/spf13/jwalterweatherman
github.com/gohugoio/hugo/utils
golang.org/x/sys/unix
github.com/fsnotify/fsnotify
github.com/gohugoio/hugo/watcher
builder for '/nix/store/k0nkmjf4kc9ss1r5n74i7gmmx35y5vgs-hugo-0.36.1.drv' failed with exit code 32
[31;1merror:[0m build of '/nix/store/k0nkmjf4kc9ss1r5n74i7gmmx35y5vgs-hugo-0.36.1.drv' failed
```
