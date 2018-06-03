From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.jira: fix build
Date: Sun, 03 Jun 2018 16:45:13 +0000
Message-ID: <41419.c394174905@nixpkgs.nixlore.dev>
In-Reply-To: <41419@nixpkgs.nixlore.dev>
References: <41419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41419#issuecomment-394174905
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41419&attempt_id=946569bc-a442-4fc2-b1dc-42eb7d9896c5)

Attempted: python36Packages.jira

Partial log (click to expand)
```
Successfully installed jira-1.0.15
/build/jira-1.0.15
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/54j40jrvc5jyb1wxxalyqrm5jhdygvbk-python3.6-jira-1.0.15
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/54j40jrvc5jyb1wxxalyqrm5jhdygvbk-python3.6-jira-1.0.15/lib  /nix/store/54j40jrvc5jyb1wxxalyqrm5jhdygvbk-python3.6-jira-1.0.15/bin
patching script interpreter paths in /nix/store/54j40jrvc5jyb1wxxalyqrm5jhdygvbk-python3.6-jira-1.0.15
checking for references to /build in /nix/store/54j40jrvc5jyb1wxxalyqrm5jhdygvbk-python3.6-jira-1.0.15...
wrapping `/nix/store/54j40jrvc5jyb1wxxalyqrm5jhdygvbk-python3.6-jira-1.0.15/bin/jirashell'...
/nix/store/54j40jrvc5jyb1wxxalyqrm5jhdygvbk-python3.6-jira-1.0.15
```
