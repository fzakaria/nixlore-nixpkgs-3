From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] drop old ghc versions 7.10.3, 8.0.2, and 8.4.3.
Date: Fri, 02 Nov 2018 19:33:13 +0000
Message-ID: <49653.c435485471@nixpkgs.nixlore.dev>
In-Reply-To: <49653@nixpkgs.nixlore.dev>
References: <49653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49653#issuecomment-435485471
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49653&attempt_id=7e0d20e4-e143-4485-95ec-a8ec0f86df51)

Attempted: zsh-git-prompt

Partial log (click to expand)
```
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/nsdvild1n39zlx09mczq0i5vxbd3b92g-zsh-git-prompt-0.5/lib
patching script interpreter paths in /nix/store/nsdvild1n39zlx09mczq0i5vxbd3b92g-zsh-git-prompt-0.5
checking for references to /build in /nix/store/nsdvild1n39zlx09mczq0i5vxbd3b92g-zsh-git-prompt-0.5...
wrong ELF type
shrinking RPATHs of ELF executables and libraries in /nix/store/w9rvygqvnixz5j19j09slk9dhyfj9yp9-zsh-git-prompt-0.5-doc
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/w9rvygqvnixz5j19j09slk9dhyfj9yp9-zsh-git-prompt-0.5-doc
checking for references to /build in /nix/store/w9rvygqvnixz5j19j09slk9dhyfj9yp9-zsh-git-prompt-0.5-doc...
/nix/store/nsdvild1n39zlx09mczq0i5vxbd3b92g-zsh-git-prompt-0.5
```
