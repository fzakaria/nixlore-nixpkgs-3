From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdrm: 2.4.92 -> 2.4.93
Date: Thu, 09 Aug 2018 10:44:22 +0000
Message-ID: <44759.c411716236@nixpkgs.nixlore.dev>
In-Reply-To: <44759@nixpkgs.nixlore.dev>
References: <44759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44759#issuecomment-411716236
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44759&attempt_id=d9815f4a-ad4b-4823-93d5-d905845b9643)

Attempted: libdrm

Partial log (click to expand)
```
shrinking /nix/store/5scvk10dvh7ssx1mqg7imkp7zbifzj51-libdrm-2.4.93-bin/bin/modetest
shrinking /nix/store/5scvk10dvh7ssx1mqg7imkp7zbifzj51-libdrm-2.4.93-bin/bin/proptest
shrinking /nix/store/5scvk10dvh7ssx1mqg7imkp7zbifzj51-libdrm-2.4.93-bin/bin/modeprint
shrinking /nix/store/5scvk10dvh7ssx1mqg7imkp7zbifzj51-libdrm-2.4.93-bin/bin/kms-universal-planes
shrinking /nix/store/5scvk10dvh7ssx1mqg7imkp7zbifzj51-libdrm-2.4.93-bin/bin/kms-steal-crtc
strip is /nix/store/4c1sp8g7p4vqi562jzj8wbcp84zxp03l-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5scvk10dvh7ssx1mqg7imkp7zbifzj51-libdrm-2.4.93-bin/bin
patching script interpreter paths in /nix/store/5scvk10dvh7ssx1mqg7imkp7zbifzj51-libdrm-2.4.93-bin
checking for references to /build in /nix/store/5scvk10dvh7ssx1mqg7imkp7zbifzj51-libdrm-2.4.93-bin...
/nix/store/si87yk4s3yclhhkl5cj99zv4b69fv9hl-libdrm-2.4.93
```
