From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lastpass-cli: 1.3.0 -> 1.3.1
Date: Sat, 19 May 2018 16:17:36 +0000
Message-ID: <40734.c390415455@nixpkgs.nixlore.dev>
In-Reply-To: <40734@nixpkgs.nixlore.dev>
References: <40734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40734#issuecomment-390415455
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40734&attempt_id=302b411a-a8e8-496b-b69b-f39bf1ad4199)

Attempted: lastpass-cli

Partial log (click to expand)
```
[100%] Built target install-doc
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5vvn86yy5pch82hvqsjp9pg6fri89d58-lastpass-cli-1.3.1
shrinking /nix/store/5vvn86yy5pch82hvqsjp9pg6fri89d58-lastpass-cli-1.3.1/bin/lpass
gzipping man pages under /nix/store/5vvn86yy5pch82hvqsjp9pg6fri89d58-lastpass-cli-1.3.1/share/man/
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5vvn86yy5pch82hvqsjp9pg6fri89d58-lastpass-cli-1.3.1/bin
patching script interpreter paths in /nix/store/5vvn86yy5pch82hvqsjp9pg6fri89d58-lastpass-cli-1.3.1
checking for references to /build in /nix/store/5vvn86yy5pch82hvqsjp9pg6fri89d58-lastpass-cli-1.3.1...
/nix/store/5vvn86yy5pch82hvqsjp9pg6fri89d58-lastpass-cli-1.3.1
```
