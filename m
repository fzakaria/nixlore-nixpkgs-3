From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pam_ldap,nss_ldap: fix build
Date: Fri, 24 Aug 2018 21:09:38 +0000
Message-ID: <45607.c415883235@nixpkgs.nixlore.dev>
In-Reply-To: <45607@nixpkgs.nixlore.dev>
References: <45607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45607#issuecomment-415883235
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45607&attempt_id=d060a6ec-03b3-4256-adbc-48f1e5ee5a23)

Attempted: nss_ldap, pam_ldap

Partial log (click to expand)
```
moving /nix/store/sa68q73cb4i9xxp05qm2nc2l036i267a-nss_ldap-265/man to /nix/store/sa68q73cb4i9xxp05qm2nc2l036i267a-nss_ldap-265/share/man
shrinking RPATHs of ELF executables and libraries in /nix/store/sa68q73cb4i9xxp05qm2nc2l036i267a-nss_ldap-265
shrinking /nix/store/sa68q73cb4i9xxp05qm2nc2l036i267a-nss_ldap-265/lib/libnss_ldap-2.5.so
gzipping man pages under /nix/store/sa68q73cb4i9xxp05qm2nc2l036i267a-nss_ldap-265/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/sa68q73cb4i9xxp05qm2nc2l036i267a-nss_ldap-265/lib
patching script interpreter paths in /nix/store/sa68q73cb4i9xxp05qm2nc2l036i267a-nss_ldap-265
checking for references to /build in /nix/store/sa68q73cb4i9xxp05qm2nc2l036i267a-nss_ldap-265...
/nix/store/sa68q73cb4i9xxp05qm2nc2l036i267a-nss_ldap-265
/nix/store/j0iw5mpwg96y1cyhl1dzh470ycm0i86i-pam_ldap-186
```
