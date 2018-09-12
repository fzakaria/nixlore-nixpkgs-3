From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vault: 0.10.4 -> 0.11.1
Date: Wed, 12 Sep 2018 19:53:08 +0000
Message-ID: <46580.c420775865@nixpkgs.nixlore.dev>
In-Reply-To: <46580@nixpkgs.nixlore.dev>
References: <46580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46580#issuecomment-420775865
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46580&attempt_id=0fd50048-2839-45f9-b874-0434272fe5bd)

Attempted: vault

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/d4d27a2dc8f8j9qh2i57ywbzbcw4acnq-vault-0.11.1
shrinking /nix/store/d4d27a2dc8f8j9qh2i57ywbzbcw4acnq-vault-0.11.1/bin/vault
cannot find section .dynamic
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/d4d27a2dc8f8j9qh2i57ywbzbcw4acnq-vault-0.11.1/bin
patching script interpreter paths in /nix/store/d4d27a2dc8f8j9qh2i57ywbzbcw4acnq-vault-0.11.1
checking for references to /build in /nix/store/d4d27a2dc8f8j9qh2i57ywbzbcw4acnq-vault-0.11.1...
cannot find section .dynamic
/nix/store/d4d27a2dc8f8j9qh2i57ywbzbcw4acnq-vault-0.11.1
```
