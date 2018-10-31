From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] saml2aws: 2.6.1 -> 2.10.0
Date: Wed, 31 Oct 2018 18:06:04 +0000
Message-ID: <49538.c434790502@nixpkgs.nixlore.dev>
In-Reply-To: <49538@nixpkgs.nixlore.dev>
References: <49538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49538#issuecomment-434790502
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49538&attempt_id=7cca8ead-25bb-4ffd-80f6-ace83d8e9221)

Attempted: saml2aws

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6bm9x2jk6q67qr88cs3fmdgx0ry717zh-saml2aws-2.10.0-bin
shrinking /nix/store/6bm9x2jk6q67qr88cs3fmdgx0ry717zh-saml2aws-2.10.0-bin/bin/saml2aws
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6bm9x2jk6q67qr88cs3fmdgx0ry717zh-saml2aws-2.10.0-bin/bin
patching script interpreter paths in /nix/store/6bm9x2jk6q67qr88cs3fmdgx0ry717zh-saml2aws-2.10.0-bin
checking for references to /build in /nix/store/6bm9x2jk6q67qr88cs3fmdgx0ry717zh-saml2aws-2.10.0-bin...
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
/nix/store/6bm9x2jk6q67qr88cs3fmdgx0ry717zh-saml2aws-2.10.0-bin
```
