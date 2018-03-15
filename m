From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vault: 0.9.4 -> 0.9.5
Date: Thu, 15 Mar 2018 19:09:44 +0000
Message-ID: <37138.c373490238@nixpkgs.nixlore.dev>
In-Reply-To: <37138@nixpkgs.nixlore.dev>
References: <37138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37138#issuecomment-373490238
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37138&attempt_id=1aab558e-c442-4502-80e7-d07e2f1beb27)

Attempted: vault

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8w89f27dfrsksnm1xs4pyplbvi6y3sfa-vault-0.9.5
shrinking /nix/store/8w89f27dfrsksnm1xs4pyplbvi6y3sfa-vault-0.9.5/bin/vault
cannot find section .dynamic
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/8w89f27dfrsksnm1xs4pyplbvi6y3sfa-vault-0.9.5/bin 
patching script interpreter paths in /nix/store/8w89f27dfrsksnm1xs4pyplbvi6y3sfa-vault-0.9.5
checking for references to /tmp/nix-build-vault-0.9.5.drv-0 in /nix/store/8w89f27dfrsksnm1xs4pyplbvi6y3sfa-vault-0.9.5...
cannot find section .dynamic
/nix/store/8w89f27dfrsksnm1xs4pyplbvi6y3sfa-vault-0.9.5
```
