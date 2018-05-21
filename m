From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bind: 9.12.1 -> 9.12.1-P2
Date: Mon, 21 May 2018 04:19:08 +0000
Message-ID: <40867.c390549114@nixpkgs.nixlore.dev>
In-Reply-To: <40867@nixpkgs.nixlore.dev>
References: <40867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40867#issuecomment-390549114
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40867&attempt_id=5f027bf6-e0a1-40a4-ab14-e47cf9ac4453)

Attempted: bind

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/4569digzbd31ylfpmi3v4ixyzfhiz39v-bind-9.12.1-P2-dnsutils/bin
patching script interpreter paths in /nix/store/4569digzbd31ylfpmi3v4ixyzfhiz39v-bind-9.12.1-P2-dnsutils
checking for references to /build in /nix/store/4569digzbd31ylfpmi3v4ixyzfhiz39v-bind-9.12.1-P2-dnsutils...
shrinking RPATHs of ELF executables and libraries in /nix/store/xnrmdj749pnmyf6l1qasbp88g15rxrw1-bind-9.12.1-P2-host
shrinking /nix/store/xnrmdj749pnmyf6l1qasbp88g15rxrw1-bind-9.12.1-P2-host/bin/host
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xnrmdj749pnmyf6l1qasbp88g15rxrw1-bind-9.12.1-P2-host/bin
patching script interpreter paths in /nix/store/xnrmdj749pnmyf6l1qasbp88g15rxrw1-bind-9.12.1-P2-host
checking for references to /build in /nix/store/xnrmdj749pnmyf6l1qasbp88g15rxrw1-bind-9.12.1-P2-host...
/nix/store/gak417g0yk38b2dsx509hcpygy9dslqv-bind-9.12.1-P2
```
