From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redir: 3.1 -> 3.2
Date: Thu, 15 Mar 2018 10:48:21 +0000
Message-ID: <37089.c373335182@nixpkgs.nixlore.dev>
In-Reply-To: <37089@nixpkgs.nixlore.dev>
References: <37089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37089#issuecomment-373335182
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37089&attempt_id=e30a560f-9ad6-4de9-94aa-0c86eea147e9)

Attempted: redir

Partial log (click to expand)
```
make[1]: Leaving directory '/tmp/nix-build-redir-3.2.drv-0/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1d9lg45iqc404f728bdcdr3s3sq9c8wf-redir-3.2
shrinking /nix/store/1d9lg45iqc404f728bdcdr3s3sq9c8wf-redir-3.2/bin/redir
gzipping man pages under /nix/store/1d9lg45iqc404f728bdcdr3s3sq9c8wf-redir-3.2/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/1d9lg45iqc404f728bdcdr3s3sq9c8wf-redir-3.2/bin 
patching script interpreter paths in /nix/store/1d9lg45iqc404f728bdcdr3s3sq9c8wf-redir-3.2
checking for references to /tmp/nix-build-redir-3.2.drv-0 in /nix/store/1d9lg45iqc404f728bdcdr3s3sq9c8wf-redir-3.2...
/nix/store/1d9lg45iqc404f728bdcdr3s3sq9c8wf-redir-3.2
```
