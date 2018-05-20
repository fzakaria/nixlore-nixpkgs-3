From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antibody: init at 3.4.6
Date: Sun, 20 May 2018 01:33:25 +0000
Message-ID: <40742.c390451151@nixpkgs.nixlore.dev>
In-Reply-To: <40742@nixpkgs.nixlore.dev>
References: <40742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40742#issuecomment-390451151
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40742&attempt_id=8909dea5-7c61-4881-bbf7-16aa073a543b)

Attempted: antibody

Partial log (click to expand)
```
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hf0b5j4cxq9jqv6y95ik3dppinm9k6mz-antibody-3.4.6-bin/bin
patching script interpreter paths in /nix/store/hf0b5j4cxq9jqv6y95ik3dppinm9k6mz-antibody-3.4.6-bin
checking for references to /build in /nix/store/hf0b5j4cxq9jqv6y95ik3dppinm9k6mz-antibody-3.4.6-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/1dqd4di4nxn204yhb26wf700ygl3g217-antibody-3.4.6
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/1dqd4di4nxn204yhb26wf700ygl3g217-antibody-3.4.6
/nix/store/1dqd4di4nxn204yhb26wf700ygl3g217-antibody-3.4.6/share/go/src/github.com/getantibody/antibody/scripts/profiling/work.sh: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/1dqd4di4nxn204yhb26wf700ygl3g217-antibody-3.4.6...
/nix/store/hf0b5j4cxq9jqv6y95ik3dppinm9k6mz-antibody-3.4.6-bin
```
