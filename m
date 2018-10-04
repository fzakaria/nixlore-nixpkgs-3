From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] checkSSLCert: 1.72.0 -> 1.73.0
Date: Thu, 04 Oct 2018 04:43:37 +0000
Message-ID: <47843.c426883610@nixpkgs.nixlore.dev>
In-Reply-To: <47843@nixpkgs.nixlore.dev>
References: <47843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47843#issuecomment-426883610
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47843&attempt_id=e94f718f-965f-4955-ab19-d05d77cde4b9)

Attempted: checkSSLCert

Partial log (click to expand)
```
install -m 644 check_ssl_cert.1 /nix/store/wxmqszji3wkadq2zvxq9jf6grsrsjdcx-check_ssl_cert-1.73.0/share/man/man1/
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/wxmqszji3wkadq2zvxq9jf6grsrsjdcx-check_ssl_cert-1.73.0
gzipping man pages under /nix/store/wxmqszji3wkadq2zvxq9jf6grsrsjdcx-check_ssl_cert-1.73.0/share/man/
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wxmqszji3wkadq2zvxq9jf6grsrsjdcx-check_ssl_cert-1.73.0/bin
patching script interpreter paths in /nix/store/wxmqszji3wkadq2zvxq9jf6grsrsjdcx-check_ssl_cert-1.73.0
/nix/store/wxmqszji3wkadq2zvxq9jf6grsrsjdcx-check_ssl_cert-1.73.0/bin/.check_ssl_cert-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/wxmqszji3wkadq2zvxq9jf6grsrsjdcx-check_ssl_cert-1.73.0...
/nix/store/wxmqszji3wkadq2zvxq9jf6grsrsjdcx-check_ssl_cert-1.73.0
```
