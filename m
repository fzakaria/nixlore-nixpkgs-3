From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectx: 0.5.1 -> 0.6.1
Date: Wed, 03 Oct 2018 11:05:38 +0000
Message-ID: <47731.c426596920@nixpkgs.nixlore.dev>
In-Reply-To: <47731@nixpkgs.nixlore.dev>
References: <47731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47731#issuecomment-426596920
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47731&attempt_id=daa79cc5-fa80-4565-b8c4-26564fb084c7)

Attempted: kubectx

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ya9zi56f5ff8y4w4c7glj7q6kpkipb66-kubectx
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ya9zi56f5ff8y4w4c7glj7q6kpkipb66-kubectx/bin
patching script interpreter paths in /nix/store/ya9zi56f5ff8y4w4c7glj7q6kpkipb66-kubectx
/nix/store/ya9zi56f5ff8y4w4c7glj7q6kpkipb66-kubectx/bin/.kubens-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/bash"
/nix/store/ya9zi56f5ff8y4w4c7glj7q6kpkipb66-kubectx/bin/.kubectx-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/ya9zi56f5ff8y4w4c7glj7q6kpkipb66-kubectx...
/nix/store/ya9zi56f5ff8y4w4c7glj7q6kpkipb66-kubectx
```
