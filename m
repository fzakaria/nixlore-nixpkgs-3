From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.jira: fix build
Date: Sun, 03 Jun 2018 16:50:17 +0000
Message-ID: <41419.c394175217@nixpkgs.nixlore.dev>
In-Reply-To: <41419@nixpkgs.nixlore.dev>
References: <41419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41419#issuecomment-394175217
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41419&attempt_id=5b168720-2cfc-4270-befa-dc043564120a)

Attempted: python36Packages.jira

Partial log (click to expand)
```
Successfully installed jira-1.0.15
/build/jira-1.0.15
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0ydczlmw1khl5gvb7094lifcjqw4n416-python3.6-jira-1.0.15
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0ydczlmw1khl5gvb7094lifcjqw4n416-python3.6-jira-1.0.15/lib  /nix/store/0ydczlmw1khl5gvb7094lifcjqw4n416-python3.6-jira-1.0.15/bin
patching script interpreter paths in /nix/store/0ydczlmw1khl5gvb7094lifcjqw4n416-python3.6-jira-1.0.15
checking for references to /build in /nix/store/0ydczlmw1khl5gvb7094lifcjqw4n416-python3.6-jira-1.0.15...
wrapping `/nix/store/0ydczlmw1khl5gvb7094lifcjqw4n416-python3.6-jira-1.0.15/bin/jirashell'...
/nix/store/0ydczlmw1khl5gvb7094lifcjqw4n416-python3.6-jira-1.0.15
```
