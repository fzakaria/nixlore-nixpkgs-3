From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/stage-1, nixos/f2fs: added F2FS resizing
Date: Tue, 19 Jun 2018 13:17:40 +0000
Message-ID: <42183.c398395459@nixpkgs.nixlore.dev>
In-Reply-To: <42183@nixpkgs.nixlore.dev>
References: <42183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42183#issuecomment-398395459
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42183&attempt_id=5fa347ee-330a-4eca-a3f8-ba0768cf4f51)

Attempted: tests.ec2-nixops

Partial log (click to expand)
```
machine: exit status 0
machine: must succeed: stat -c %S -f /
machine# [    7.784743] sshd[770]: pam_unix(sshd:session): session closed for user root
machine: exit status 0
error: wrong free space 2078097408 at (eval 16) line 53, <__ANONIO__> line 429.
wrong free space 2078097408 at (eval 16) line 53, <__ANONIO__> line 429.
cleaning up
killing machine (pid 596)
builder for '/nix/store/0cbgj0hfrhm4q13ar9cr02lp8jni4ffx-vm-test-run-ec2-nixops-userdata.drv' failed with exit code 255
error: build of '/nix/store/0cbgj0hfrhm4q13ar9cr02lp8jni4ffx-vm-test-run-ec2-nixops-userdata.drv' failed
```
