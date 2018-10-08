From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] any-nix-shell: init at 1.1.0
Date: Mon, 08 Oct 2018 18:40:55 +0000
Message-ID: <46743.c427938767@nixpkgs.nixlore.dev>
In-Reply-To: <46743@nixpkgs.nixlore.dev>
References: <46743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46743#issuecomment-427938767
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46743&attempt_id=8ce8a071-0abf-4d2f-88d3-67e25b613e35)

Attempted: any-nix-shell

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/m0f347mldvgh93frg60gbryq6rz754lb-any-nix-shell-1.1.0
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/m0f347mldvgh93frg60gbryq6rz754lb-any-nix-shell-1.1.0/bin
patching script interpreter paths in /nix/store/m0f347mldvgh93frg60gbryq6rz754lb-any-nix-shell-1.1.0
/nix/store/m0f347mldvgh93frg60gbryq6rz754lb-any-nix-shell-1.1.0/bin/.any-nix-shell-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/sh"
/nix/store/m0f347mldvgh93frg60gbryq6rz754lb-any-nix-shell-1.1.0/bin/nix-shell-info: interpreter directive changed from "/bin/sh" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/sh"
/nix/store/m0f347mldvgh93frg60gbryq6rz754lb-any-nix-shell-1.1.0/bin/.any-nix-shell-wrapper: interpreter directive changed from "/bin/sh" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/sh"
/nix/store/m0f347mldvgh93frg60gbryq6rz754lb-any-nix-shell-1.1.0/bin/.any-nix-run-wrapper: interpreter directive changed from "/bin/sh" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/m0f347mldvgh93frg60gbryq6rz754lb-any-nix-shell-1.1.0...
/nix/store/m0f347mldvgh93frg60gbryq6rz754lb-any-nix-shell-1.1.0
```
