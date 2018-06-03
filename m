From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.jira: fix build
Date: Sun, 03 Jun 2018 20:06:53 +0000
Message-ID: <41419.c394187639@nixpkgs.nixlore.dev>
In-Reply-To: <41419@nixpkgs.nixlore.dev>
References: <41419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41419#issuecomment-394187639
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41419&attempt_id=649204fb-aea9-4766-a94d-e401750f4e7c)

Attempted: python36Packages.jira

Partial log (click to expand)
```
Successfully installed jira-1.0.15
/build/jira-1.0.15
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/pn62bfsap3791mvgz7pq63hlf8gjdgin-python3.6-jira-1.0.15
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pn62bfsap3791mvgz7pq63hlf8gjdgin-python3.6-jira-1.0.15/lib  /nix/store/pn62bfsap3791mvgz7pq63hlf8gjdgin-python3.6-jira-1.0.15/bin
patching script interpreter paths in /nix/store/pn62bfsap3791mvgz7pq63hlf8gjdgin-python3.6-jira-1.0.15
checking for references to /build in /nix/store/pn62bfsap3791mvgz7pq63hlf8gjdgin-python3.6-jira-1.0.15...
wrapping `/nix/store/pn62bfsap3791mvgz7pq63hlf8gjdgin-python3.6-jira-1.0.15/bin/jirashell'...
/nix/store/pn62bfsap3791mvgz7pq63hlf8gjdgin-python3.6-jira-1.0.15
```
