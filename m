From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubeval: init at 0.7.3
Date: Fri, 05 Oct 2018 06:35:14 +0000
Message-ID: <47692.c427260995@nixpkgs.nixlore.dev>
In-Reply-To: <47692@nixpkgs.nixlore.dev>
References: <47692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47692#issuecomment-427260995
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47692&attempt_id=c97ca12f-a122-4448-9c42-fa7297145752)

Attempted: kubeval

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7ph0f916l2py89gbklk7lhnnyx7jjvxw-kubeval-0.7.3-bin
shrinking /nix/store/7ph0f916l2py89gbklk7lhnnyx7jjvxw-kubeval-0.7.3-bin/bin/kubeval
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7ph0f916l2py89gbklk7lhnnyx7jjvxw-kubeval-0.7.3-bin/bin
patching script interpreter paths in /nix/store/7ph0f916l2py89gbklk7lhnnyx7jjvxw-kubeval-0.7.3-bin
checking for references to /build in /nix/store/7ph0f916l2py89gbklk7lhnnyx7jjvxw-kubeval-0.7.3-bin...
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
/nix/store/7ph0f916l2py89gbklk7lhnnyx7jjvxw-kubeval-0.7.3-bin
```
