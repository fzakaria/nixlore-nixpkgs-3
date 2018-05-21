From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gqrx: 2.11.4 -> 2.11.5
Date: Mon, 21 May 2018 02:46:01 +0000
Message-ID: <40859.c390538768@nixpkgs.nixlore.dev>
In-Reply-To: <40859@nixpkgs.nixlore.dev>
References: <40859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40859#issuecomment-390538768
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40859&attempt_id=6cb33d60-90b4-4023-9598-899f4ed3fa23)

Attempted: gqrx

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5acsyhx91bwhynvvj51sy9lzgbs03kh2-gqrx-2.11.5
shrinking /nix/store/5acsyhx91bwhynvvj51sy9lzgbs03kh2-gqrx-2.11.5/bin/gqrx
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5acsyhx91bwhynvvj51sy9lzgbs03kh2-gqrx-2.11.5/bin
patching script interpreter paths in /nix/store/5acsyhx91bwhynvvj51sy9lzgbs03kh2-gqrx-2.11.5
checking for references to /build in /nix/store/5acsyhx91bwhynvvj51sy9lzgbs03kh2-gqrx-2.11.5...
postPatchMkspecs
postPatchMkspecs
/nix/store/5acsyhx91bwhynvvj51sy9lzgbs03kh2-gqrx-2.11.5
```
