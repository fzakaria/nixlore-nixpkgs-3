From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gpgme: enable python3 support
Date: Thu, 18 Oct 2018 12:35:15 +0000
Message-ID: <46304.c430991433@nixpkgs.nixlore.dev>
In-Reply-To: <46304@nixpkgs.nixlore.dev>
References: <46304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46304#issuecomment-430991433
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46304&attempt_id=4739a43f-baac-402c-b3c7-57f9f4990d02)

Attempted: python3Packages.gpgme

Partial log (click to expand)
```
shrinking /nix/store/72wfnshv009a5m211l0zmgfmlsrpss6q-gpgme-1.12.0-dev/bin/gpgme-tool
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/72wfnshv009a5m211l0zmgfmlsrpss6q-gpgme-1.12.0-dev/bin
patching script interpreter paths in /nix/store/72wfnshv009a5m211l0zmgfmlsrpss6q-gpgme-1.12.0-dev
/nix/store/72wfnshv009a5m211l0zmgfmlsrpss6q-gpgme-1.12.0-dev/bin/gpgme-config: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/72wfnshv009a5m211l0zmgfmlsrpss6q-gpgme-1.12.0-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/b3x9nskcp09jjg51fxcgp49gkdnxqi1z-gpgme-1.12.0-info
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/b3x9nskcp09jjg51fxcgp49gkdnxqi1z-gpgme-1.12.0-info
checking for references to /build in /nix/store/b3x9nskcp09jjg51fxcgp49gkdnxqi1z-gpgme-1.12.0-info...
```
