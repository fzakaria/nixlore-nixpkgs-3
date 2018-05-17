From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] debianutils: 4.8.4 -> 4.8.6
Date: Thu, 17 May 2018 15:16:42 +0000
Message-ID: <40678.c389903298@nixpkgs.nixlore.dev>
In-Reply-To: <40678@nixpkgs.nixlore.dev>
References: <40678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40678#issuecomment-389903298
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40678&attempt_id=4ed05479-230e-4d11-ad71-32da4c4fad01)

Attempted: debianutils

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/gmfdcjq3hyvb7r1xwwfrasyv2y0ml60c-debianutils-4.8.6/bin  /nix/store/gmfdcjq3hyvb7r1xwwfrasyv2y0ml60c-debianutils-4.8.6/sbin
patching script interpreter paths in /nix/store/gmfdcjq3hyvb7r1xwwfrasyv2y0ml60c-debianutils-4.8.6
/nix/store/gmfdcjq3hyvb7r1xwwfrasyv2y0ml60c-debianutils-4.8.6/sbin/remove-shell: interpreter directive changed from "/bin/sh -e" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh -e"
/nix/store/gmfdcjq3hyvb7r1xwwfrasyv2y0ml60c-debianutils-4.8.6/sbin/add-shell: interpreter directive changed from "/bin/sh -e" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh -e"
/nix/store/gmfdcjq3hyvb7r1xwwfrasyv2y0ml60c-debianutils-4.8.6/sbin/installkernel: interpreter directive changed from "/bin/sh" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh"
/nix/store/gmfdcjq3hyvb7r1xwwfrasyv2y0ml60c-debianutils-4.8.6/bin/savelog: interpreter directive changed from " /bin/sh" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh"
/nix/store/gmfdcjq3hyvb7r1xwwfrasyv2y0ml60c-debianutils-4.8.6/bin/which: interpreter directive changed from " /bin/sh" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/gmfdcjq3hyvb7r1xwwfrasyv2y0ml60c-debianutils-4.8.6...
moving /nix/store/gmfdcjq3hyvb7r1xwwfrasyv2y0ml60c-debianutils-4.8.6/sbin/* to /nix/store/gmfdcjq3hyvb7r1xwwfrasyv2y0ml60c-debianutils-4.8.6/bin
/nix/store/gmfdcjq3hyvb7r1xwwfrasyv2y0ml60c-debianutils-4.8.6
```
