From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloud-init: reduce closure size
Date: Fri, 20 Apr 2018 14:38:15 +0000
Message-ID: <39254.c383117204@nixpkgs.nixlore.dev>
In-Reply-To: <39254@nixpkgs.nixlore.dev>
References: <39254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39254#issuecomment-383117204
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39254&attempt_id=caf7072c-a538-4b9a-8b87-e14a059438e3)

Attempted: cloud-init

Partial log (click to expand)
```
/build/cloud-init-0.7.9
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/223csr851wmkq5arkh9dkxxnw9f8rz9g-cloud-init-0.7.9
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/223csr851wmkq5arkh9dkxxnw9f8rz9g-cloud-init-0.7.9/lib  /nix/store/223csr851wmkq5arkh9dkxxnw9f8rz9g-cloud-init-0.7.9/bin
patching script interpreter paths in /nix/store/223csr851wmkq5arkh9dkxxnw9f8rz9g-cloud-init-0.7.9
/nix/store/223csr851wmkq5arkh9dkxxnw9f8rz9g-cloud-init-0.7.9/lib/python2.7/site-packages/nix/store/223csr851wmkq5arkh9dkxxnw9f8rz9g-cloud-init-0.7.9/lib/systemd/system-generators/cloud-init-generator: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/223csr851wmkq5arkh9dkxxnw9f8rz9g-cloud-init-0.7.9...
wrapping `/nix/store/223csr851wmkq5arkh9dkxxnw9f8rz9g-cloud-init-0.7.9/bin/cloud-init'...
/nix/store/223csr851wmkq5arkh9dkxxnw9f8rz9g-cloud-init-0.7.9
```
