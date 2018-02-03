From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doom-bcc-git: init at 2018.01.04
Date: Sat, 03 Feb 2018 23:44:21 +0000
Message-ID: <34572.c362866617@nixpkgs.nixlore.dev>
In-Reply-To: <34572@nixpkgs.nixlore.dev>
References: <34572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34572#issuecomment-362866617
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34572&attempt_id=ba869499-618c-46c8-ba46-a3cbe3be80c3)

Partial log (click to expand)
```
'lib/zcommon/master.bcs' -> '/nix/store/rw48hgf9q65vjb2x1kfijq8hns3lzf9k-doom-bcc-git-0.8.0.2018.01.04/lib/bcc/zcommon/master.bcs'
'lib/zcommon/zandronum.bcs' -> '/nix/store/rw48hgf9q65vjb2x1kfijq8hns3lzf9k-doom-bcc-git-0.8.0.2018.01.04/lib/bcc/zcommon/zandronum.bcs'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rw48hgf9q65vjb2x1kfijq8hns3lzf9k-doom-bcc-git-0.8.0.2018.01.04
shrinking /nix/store/rw48hgf9q65vjb2x1kfijq8hns3lzf9k-doom-bcc-git-0.8.0.2018.01.04/bin/bcc
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/rw48hgf9q65vjb2x1kfijq8hns3lzf9k-doom-bcc-git-0.8.0.2018.01.04/lib  /nix/store/rw48hgf9q65vjb2x1kfijq8hns3lzf9k-doom-bcc-git-0.8.0.2018.01.04/bin 
patching script interpreter paths in /nix/store/rw48hgf9q65vjb2x1kfijq8hns3lzf9k-doom-bcc-git-0.8.0.2018.01.04
checking for references to /tmp/nix-build-doom-bcc-git-0.8.0.2018.01.04.drv-0 in /nix/store/rw48hgf9q65vjb2x1kfijq8hns3lzf9k-doom-bcc-git-0.8.0.2018.01.04...
/nix/store/rw48hgf9q65vjb2x1kfijq8hns3lzf9k-doom-bcc-git-0.8.0.2018.01.04
```
