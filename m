From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.GitPython: set path to git executable
Date: Mon, 11 Jun 2018 16:38:03 +0000
Message-ID: <41844.c396306415@nixpkgs.nixlore.dev>
In-Reply-To: <41844@nixpkgs.nixlore.dev>
References: <41844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41844#issuecomment-396306415
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41844&attempt_id=59cf007f-1f97-4b57-9514-0180babbfc4f)

Attempted: pythonPackages.GitPython, python3Packages.GitPython

Partial log (click to expand)
```
Requirement already satisfied: smmap2>=2.0.0 in /nix/store/yxfvshqpd51jraqxp9b4gm11wac58k2b-python3.6-smmap2-2.0.3/lib/python3.6/site-packages (from gitdb2>=2.0.0->GitPython==2.1.9) (2.0.3)
Installing collected packages: GitPython
Successfully installed GitPython-2.1.9
/build/GitPython-2.1.9
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/n0bqc7b4g74mps9cb87db8nnbhwlp08l-python3.6-GitPython-2.1.9
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/n0bqc7b4g74mps9cb87db8nnbhwlp08l-python3.6-GitPython-2.1.9/lib
patching script interpreter paths in /nix/store/n0bqc7b4g74mps9cb87db8nnbhwlp08l-python3.6-GitPython-2.1.9
checking for references to /build in /nix/store/n0bqc7b4g74mps9cb87db8nnbhwlp08l-python3.6-GitPython-2.1.9...
```
