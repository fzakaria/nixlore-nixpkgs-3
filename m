From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krb5: add linux keyring support
Date: Mon, 20 Aug 2018 04:55:20 +0000
Message-ID: <45360.c414197118@nixpkgs.nixlore.dev>
In-Reply-To: <45360@nixpkgs.nixlore.dev>
References: <45360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45360#issuecomment-414197118
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45360&attempt_id=d11ab320-f9da-4c27-af7c-7040af1c283e)

Attempted: krb5

Partial log (click to expand)
```
shrinking /nix/store/kyz2qxqr7ph7y87596lpb542n30lnd2q-krb5-1.15.2-dev/bin/ktutil
shrinking /nix/store/kyz2qxqr7ph7y87596lpb542n30lnd2q-krb5-1.15.2-dev/bin/kadmin
/nix/store/3bq0zgzfmfynpkwxs0f6r5xrasi987ps-binutils-2.30/bin/strip is /nix/store/3bq0zgzfmfynpkwxs0f6r5xrasi987ps-binutils-2.30/bin/strip
stripping (with command /nix/store/3bq0zgzfmfynpkwxs0f6r5xrasi987ps-binutils-2.30/bin/strip and flags -S) in /nix/store/kyz2qxqr7ph7y87596lpb542n30lnd2q-krb5-1.15.2-dev/lib  /nix/store/kyz2qxqr7ph7y87596lpb542n30lnd2q-krb5-1.15.2-dev/bin
patching script interpreter paths in /nix/store/kyz2qxqr7ph7y87596lpb542n30lnd2q-krb5-1.15.2-dev
/nix/store/kyz2qxqr7ph7y87596lpb542n30lnd2q-krb5-1.15.2-dev/bin/krb5-config: interpreter directive changed from "/bin/sh" to "/nix/store/pn25sii0c80bics4wbis6wl8411zp5v9-bash-4.4-p23/bin/sh"
/nix/store/kyz2qxqr7ph7y87596lpb542n30lnd2q-krb5-1.15.2-dev/bin/k5srvutil: interpreter directive changed from "/bin/sh" to "/nix/store/pn25sii0c80bics4wbis6wl8411zp5v9-bash-4.4-p23/bin/sh"
/nix/store/kyz2qxqr7ph7y87596lpb542n30lnd2q-krb5-1.15.2-dev/bin/compile_et: interpreter directive changed from "/bin/sh" to "/nix/store/pn25sii0c80bics4wbis6wl8411zp5v9-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/kyz2qxqr7ph7y87596lpb542n30lnd2q-krb5-1.15.2-dev...
/nix/store/0m8rfj78v5xyzc15v6rw5yi6snm5hffy-krb5-1.15.2
```
