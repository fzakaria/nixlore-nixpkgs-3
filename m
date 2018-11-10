From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] checkSSLCert: 1.73.0 -> 1.76.0
Date: Sat, 10 Nov 2018 08:20:57 +0000
Message-ID: <50146.c437567412@nixpkgs.nixlore.dev>
In-Reply-To: <50146@nixpkgs.nixlore.dev>
References: <50146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50146#issuecomment-437567412
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50146&attempt_id=4d66b10d-3f45-436b-bd61-83cbd2b9064e)

Attempted: checkSSLCert

Partial log (click to expand)
```
install -m 644 check_ssl_cert.1 /nix/store/d2kkyklv84iam3i4a47lviawn6k2ik6q-check_ssl_cert-1.76.0/share/man/man1/
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/d2kkyklv84iam3i4a47lviawn6k2ik6q-check_ssl_cert-1.76.0
gzipping man pages under /nix/store/d2kkyklv84iam3i4a47lviawn6k2ik6q-check_ssl_cert-1.76.0/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/d2kkyklv84iam3i4a47lviawn6k2ik6q-check_ssl_cert-1.76.0/bin
patching script interpreter paths in /nix/store/d2kkyklv84iam3i4a47lviawn6k2ik6q-check_ssl_cert-1.76.0
/nix/store/d2kkyklv84iam3i4a47lviawn6k2ik6q-check_ssl_cert-1.76.0/bin/.check_ssl_cert-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/d2kkyklv84iam3i4a47lviawn6k2ik6q-check_ssl_cert-1.76.0...
/nix/store/d2kkyklv84iam3i4a47lviawn6k2ik6q-check_ssl_cert-1.76.0
```
