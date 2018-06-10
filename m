From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupg: 2.2.7 -> 2.2.8
Date: Sun, 10 Jun 2018 21:20:28 +0000
Message-ID: <41808.c396083003@nixpkgs.nixlore.dev>
In-Reply-To: <41808@nixpkgs.nixlore.dev>
References: <41808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41808#issuecomment-396083003
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41808&attempt_id=3e1811d1-08c0-48bc-a84d-bd3aba7f79c0)

Attempted: gnupg

Partial log (click to expand)
```
shrinking /nix/store/d63w7xvnj4rq8pg6lnll6z6ll46z02h8-gnupg-2.2.8/bin/gpg
shrinking /nix/store/d63w7xvnj4rq8pg6lnll6z6ll46z02h8-gnupg-2.2.8/bin/gpgsm
gzipping man pages under /nix/store/d63w7xvnj4rq8pg6lnll6z6ll46z02h8-gnupg-2.2.8/share/man/
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/d63w7xvnj4rq8pg6lnll6z6ll46z02h8-gnupg-2.2.8/lib  /nix/store/d63w7xvnj4rq8pg6lnll6z6ll46z02h8-gnupg-2.2.8/libexec  /nix/store/d63w7xvnj4rq8pg6lnll6z6ll46z02h8-gnupg-2.2.8/bin  /nix/store/d63w7xvnj4rq8pg6lnll6z6ll46z02h8-gnupg-2.2.8/sbin
patching script interpreter paths in /nix/store/d63w7xvnj4rq8pg6lnll6z6ll46z02h8-gnupg-2.2.8
/nix/store/d63w7xvnj4rq8pg6lnll6z6ll46z02h8-gnupg-2.2.8/sbin/addgnupghome: interpreter directive changed from "/bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
/nix/store/d63w7xvnj4rq8pg6lnll6z6ll46z02h8-gnupg-2.2.8/sbin/applygnupgdefaults: interpreter directive changed from "/bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/d63w7xvnj4rq8pg6lnll6z6ll46z02h8-gnupg-2.2.8...
moving /nix/store/d63w7xvnj4rq8pg6lnll6z6ll46z02h8-gnupg-2.2.8/sbin/* to /nix/store/d63w7xvnj4rq8pg6lnll6z6ll46z02h8-gnupg-2.2.8/bin
```
