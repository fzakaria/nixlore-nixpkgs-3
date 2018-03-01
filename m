From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hg-git: 0.8.10 -> 0.8.11
Date: Thu, 01 Mar 2018 14:51:25 +0000
Message-ID: <36144.c369615773@nixpkgs.nixlore.dev>
In-Reply-To: <36144@nixpkgs.nixlore.dev>
References: <36144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36144#issuecomment-369615773
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36144&attempt_id=7e1da4d7-eb93-41d7-85a7-cf14f44ca73c)

Partial log (click to expand)
```
shrinking /nix/store/igxayr4bpajlciw09h5asw8m25061l7x-mercurial-4.5/lib/python2.7/site-packages/mercurial/cext/bdiff.so
shrinking /nix/store/igxayr4bpajlciw09h5asw8m25061l7x-mercurial-4.5/lib/python2.7/site-packages/mercurial/cext/osutil.so
gzipping man pages under /nix/store/igxayr4bpajlciw09h5asw8m25061l7x-mercurial-4.5/share/man/
strip is /nix/store/ki5nz16mh8h8qngsxi6wfr38ifzi064i-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/igxayr4bpajlciw09h5asw8m25061l7x-mercurial-4.5/lib  /nix/store/igxayr4bpajlciw09h5asw8m25061l7x-mercurial-4.5/bin 
patching script interpreter paths in /nix/store/igxayr4bpajlciw09h5asw8m25061l7x-mercurial-4.5
/nix/store/igxayr4bpajlciw09h5asw8m25061l7x-mercurial-4.5/share/cgi-bin/hgweb.cgi: interpreter directive changed from "/usr/bin/env python" to "/nix/store/5972adnj2q91bc4wd6azryinj2y4bpxa-python-2.7.14/bin/python"
checking for references to /tmp/nix-build-mercurial-4.5.drv-0 in /nix/store/igxayr4bpajlciw09h5asw8m25061l7x-mercurial-4.5...
wrapping `/nix/store/igxayr4bpajlciw09h5asw8m25061l7x-mercurial-4.5/bin/.hg-wrapped'...
/nix/store/igxayr4bpajlciw09h5asw8m25061l7x-mercurial-4.5
```
