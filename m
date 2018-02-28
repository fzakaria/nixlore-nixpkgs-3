From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vault: 0.9.0 -> 0.9.4
Date: Wed, 28 Feb 2018 05:08:07 +0000
Message-ID: <36082.c369123232@nixpkgs.nixlore.dev>
In-Reply-To: <36082@nixpkgs.nixlore.dev>
References: <36082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36082#issuecomment-369123232
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36082&attempt_id=d00e44b5-9059-4bdc-8dc6-53c3fbb10652)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/kp72kh1a4dy4pdj5i4qnngmwz9083yjf-vault-0.9.4
shrinking /nix/store/kp72kh1a4dy4pdj5i4qnngmwz9083yjf-vault-0.9.4/bin/vault
cannot find section .dynamic
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/kp72kh1a4dy4pdj5i4qnngmwz9083yjf-vault-0.9.4/bin 
patching script interpreter paths in /nix/store/kp72kh1a4dy4pdj5i4qnngmwz9083yjf-vault-0.9.4
checking for references to /tmp/nix-build-vault-0.9.4.drv-0 in /nix/store/kp72kh1a4dy4pdj5i4qnngmwz9083yjf-vault-0.9.4...
cannot find section .dynamic
/nix/store/kp72kh1a4dy4pdj5i4qnngmwz9083yjf-vault-0.9.4
```
