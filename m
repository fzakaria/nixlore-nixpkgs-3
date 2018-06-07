From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.autograd: init at 1.2
Date: Thu, 07 Jun 2018 02:59:47 +0000
Message-ID: <41558.c395277323@nixpkgs.nixlore.dev>
In-Reply-To: <41558@nixpkgs.nixlore.dev>
References: <41558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41558#issuecomment-395277323
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41558&attempt_id=a0dc6d16-5b70-4668-b9f5-ac1889c4b76e)

Attempted: python3.pkgs.autograd, python2.pkgs.autograd

Partial log (click to expand)
```
Successfully installed autograd-1.2
/build/autograd-1.2
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7hbj8gpsw6pww80qh86w4vssk2frk5hl-python3.6-autograd-1.2
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7hbj8gpsw6pww80qh86w4vssk2frk5hl-python3.6-autograd-1.2/lib
patching script interpreter paths in /nix/store/7hbj8gpsw6pww80qh86w4vssk2frk5hl-python3.6-autograd-1.2
checking for references to /build in /nix/store/7hbj8gpsw6pww80qh86w4vssk2frk5hl-python3.6-autograd-1.2...
/nix/store/7hbj8gpsw6pww80qh86w4vssk2frk5hl-python3.6-autograd-1.2
/nix/store/c98x45gi0vhq1snz7db8qprymzrcqps5-python2.7-autograd-1.2
```
