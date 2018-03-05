From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powerline-go: init at 1.8.2
Date: Mon, 05 Mar 2018 13:39:06 +0000
Message-ID: <36337.c370421475@nixpkgs.nixlore.dev>
In-Reply-To: <36337@nixpkgs.nixlore.dev>
References: <36337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36337#issuecomment-370421475
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36337&attempt_id=aa515d24-28b5-442f-8a85-0f20d2419ab4)

Partial log (click to expand)
```
/private/tmp/nix-build-powerline-go-1.8.2.drv-0/go /private/tmp/nix-build-powerline-go-1.8.2.drv-0
/private/tmp/nix-build-powerline-go-1.8.2.drv-0
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/pyfanm3b8jgfh7iaqfhi1rbwib5ksnp3-powerline-go-1.8.2-bin/bin
patching script interpreter paths in /nix/store/pyfanm3b8jgfh7iaqfhi1rbwib5ksnp3-powerline-go-1.8.2-bin
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/x6fz9dbq5xmxljzm6cr7k6vcjaxknzld-powerline-go-1.8.2
/nix/store/x6fz9dbq5xmxljzm6cr7k6vcjaxknzld-powerline-go-1.8.2/share/go/src/github.com/justjanne/powerline-go/generatePreview.sh: interpreter directive changed from "/bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/pyfanm3b8jgfh7iaqfhi1rbwib5ksnp3-powerline-go-1.8.2-bin
```
