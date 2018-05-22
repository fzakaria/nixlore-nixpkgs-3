From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vala: 0.36, 0.38 and 0.40 update point releases
Date: Tue, 22 May 2018 04:26:25 +0000
Message-ID: <40873.c390858737@nixpkgs.nixlore.dev>
In-Reply-To: <40873@nixpkgs.nixlore.dev>
References: <40873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40873#issuecomment-390858737
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40873&attempt_id=336df27f-b69f-44a6-bf90-9c1e49f11d5c)

Attempted: vala

Partial log (click to expand)
```
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/g7pxiadcw5saiwgd39apxxi5sma4kbl0-vala-0.38.9/lib  /nix/store/g7pxiadcw5saiwgd39apxxi5sma4kbl0-vala-0.38.9/bin
patching script interpreter paths in /nix/store/g7pxiadcw5saiwgd39apxxi5sma4kbl0-vala-0.38.9
/nix/store/g7pxiadcw5saiwgd39apxxi5sma4kbl0-vala-0.38.9/bin/vala-gen-introspect-0.38: interpreter directive changed from "/bin/sh" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/g7pxiadcw5saiwgd39apxxi5sma4kbl0-vala-0.38.9...
shrinking RPATHs of ELF executables and libraries in /nix/store/z95p422v4apwwab7q8y5yn3sgwhi7n2r-vala-0.38.9-devdoc
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/z95p422v4apwwab7q8y5yn3sgwhi7n2r-vala-0.38.9-devdoc
checking for references to /build in /nix/store/z95p422v4apwwab7q8y5yn3sgwhi7n2r-vala-0.38.9-devdoc...
/nix/store/g7pxiadcw5saiwgd39apxxi5sma4kbl0-vala-0.38.9
```
