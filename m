From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Vault: 0.9.4 -> 0.9.5, fix test
Date: Wed, 07 Mar 2018 23:18:31 +0000
Message-ID: <36458.c371320706@nixpkgs.nixlore.dev>
In-Reply-To: <36458@nixpkgs.nixlore.dev>
References: <36458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36458#issuecomment-371320706
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36458&attempt_id=de27fbd0-a181-4770-9229-72fa6d94f845)

Partial log (click to expand)
```

==> Results:
total 82M
-rwxr-xr-x 1 nixbld1 nixbld 82M Mar  7 23:21 vault
installing
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/0sms6ml34zwqx52zyfv6gqsxsgcimfky-vault-0.9.5/bin
patching script interpreter paths in /nix/store/0sms6ml34zwqx52zyfv6gqsxsgcimfky-vault-0.9.5
/nix/store/0sms6ml34zwqx52zyfv6gqsxsgcimfky-vault-0.9.5
```
