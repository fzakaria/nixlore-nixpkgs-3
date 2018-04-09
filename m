From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh: 5.4.2 -> 5.5
Date: Mon, 09 Apr 2018 15:45:00 +0000
Message-ID: <38652.c379798077@nixpkgs.nixlore.dev>
In-Reply-To: <38652@nixpkgs.nixlore.dev>
References: <38652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38652#issuecomment-379798077
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38652&attempt_id=0a11657a-7f44-4b72-92b2-96d9fadd30ac)

Attempted: zsh

Partial log (click to expand)
```
fi
mkdir -m 755 -p -- /nix/store/nxrbq21fvlpma1ii614a02hwza88ffp0-zsh-5.5/share/zsh/5.5/help
make[1]: Leaving directory '/private/tmp/nix-build-zsh-5.5.drv-0/zsh-5.5/Doc'
post-installation fixup
gzipping man pages under /nix/store/nxrbq21fvlpma1ii614a02hwza88ffp0-zsh-5.5/share/man/
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/nxrbq21fvlpma1ii614a02hwza88ffp0-zsh-5.5/lib  /nix/store/nxrbq21fvlpma1ii614a02hwza88ffp0-zsh-5.5/bin
patching script interpreter paths in /nix/store/nxrbq21fvlpma1ii614a02hwza88ffp0-zsh-5.5
/nix/store/nxrbq21fvlpma1ii614a02hwza88ffp0-zsh-5.5/share/zsh/5.5/functions/harden: interpreter directive changed from "/bin/sh" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/sh"
/nix/store/nxrbq21fvlpma1ii614a02hwza88ffp0-zsh-5.5
```
