From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pam_ldap,nss_ldap: fix build
Date: Fri, 24 Aug 2018 21:09:22 +0000
Message-ID: <45607.c415883178@nixpkgs.nixlore.dev>
In-Reply-To: <45607@nixpkgs.nixlore.dev>
References: <45607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45607#issuecomment-415883178
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45607&attempt_id=6b6dd5b2-9e6f-4689-99fc-8ecea89a5f6a)

Attempted: nss_ldap, pam_ldap

Partial log (click to expand)
```
moving /nix/store/64xknr3pkkm3pymx44aknljw350s9fsf-pam_ldap-186/man to /nix/store/64xknr3pkkm3pymx44aknljw350s9fsf-pam_ldap-186/share/man
shrinking RPATHs of ELF executables and libraries in /nix/store/64xknr3pkkm3pymx44aknljw350s9fsf-pam_ldap-186
shrinking /nix/store/64xknr3pkkm3pymx44aknljw350s9fsf-pam_ldap-186/lib/security/pam_ldap.so
gzipping man pages under /nix/store/64xknr3pkkm3pymx44aknljw350s9fsf-pam_ldap-186/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/64xknr3pkkm3pymx44aknljw350s9fsf-pam_ldap-186/lib
patching script interpreter paths in /nix/store/64xknr3pkkm3pymx44aknljw350s9fsf-pam_ldap-186
checking for references to /build in /nix/store/64xknr3pkkm3pymx44aknljw350s9fsf-pam_ldap-186...
/nix/store/g18m20zlna26b064cam7adbdlrbsqmzg-nss_ldap-265
/nix/store/64xknr3pkkm3pymx44aknljw350s9fsf-pam_ldap-186
```
