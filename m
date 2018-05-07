From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iml: use openblas instead of atlas
Date: Mon, 07 May 2018 20:07:27 +0000
Message-ID: <40141.c387187693@nixpkgs.nixlore.dev>
In-Reply-To: <40141@nixpkgs.nixlore.dev>
References: <40141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40141#issuecomment-387187693
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40141&attempt_id=23fc172c-5df9-4bcb-9748-061e1163096a)

Attempted: iml

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/build/iml-1.0.5'
make[1]: Leaving directory '/build/iml-1.0.5'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4a0zz0asmbfka87mjkci707763xwdc06-iml-1.0.5
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4a0zz0asmbfka87mjkci707763xwdc06-iml-1.0.5/lib
patching script interpreter paths in /nix/store/4a0zz0asmbfka87mjkci707763xwdc06-iml-1.0.5
checking for references to /build in /nix/store/4a0zz0asmbfka87mjkci707763xwdc06-iml-1.0.5...
/nix/store/4a0zz0asmbfka87mjkci707763xwdc06-iml-1.0.5
```
