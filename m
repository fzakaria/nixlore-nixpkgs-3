From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pam_ldap,nss_ldap: fix build
Date: Fri, 24 Aug 2018 21:09:09 +0000
Message-ID: <45607.c415883136@nixpkgs.nixlore.dev>
In-Reply-To: <45607@nixpkgs.nixlore.dev>
References: <45607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45607#issuecomment-415883136
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45607&attempt_id=02c39373-3a8e-4fd8-a4f7-b67259ec3b9e)

Attempted: pam_ldap

The following builds were skipped because they don't evaluate on x86_64-darwin: nss_ldap

Partial log (click to expand)
```
test -z "/nix/store/28zcgkdrck5mpncfc64rphlsf52px3lk-pam_ldap-186/man/man5" || mkdir -p -- "/nix/store/28zcgkdrck5mpncfc64rphlsf52px3lk-pam_ldap-186/man/man5"
 /nix/store/s1611b09rakv7k80gb4x66fi3hgpbnn1-coreutils-8.29/bin/install -c -m 644 './pam_ldap.5' '/nix/store/28zcgkdrck5mpncfc64rphlsf52px3lk-pam_ldap-186/man/man5/pam_ldap.5'
make[1]: Leaving directory '/private/tmp/nix-build-pam_ldap-186.drv-0/pam_ldap-186'
post-installation fixup
moving /nix/store/28zcgkdrck5mpncfc64rphlsf52px3lk-pam_ldap-186/man to /nix/store/28zcgkdrck5mpncfc64rphlsf52px3lk-pam_ldap-186/share/man
gzipping man pages under /nix/store/28zcgkdrck5mpncfc64rphlsf52px3lk-pam_ldap-186/share/man/
strip is /nix/store/vvbmqsh5ikrxkiwj71dwfbzcwf4bfav8-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/28zcgkdrck5mpncfc64rphlsf52px3lk-pam_ldap-186/lib
patching script interpreter paths in /nix/store/28zcgkdrck5mpncfc64rphlsf52px3lk-pam_ldap-186
/nix/store/28zcgkdrck5mpncfc64rphlsf52px3lk-pam_ldap-186
```
