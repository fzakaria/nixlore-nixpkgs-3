From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cutecom: 0.45.0 -> 0.50.0
Date: Fri, 31 Aug 2018 02:47:59 +0000
Message-ID: <45838.c417534232@nixpkgs.nixlore.dev>
In-Reply-To: <45838@nixpkgs.nixlore.dev>
References: <45838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45838#issuecomment-417534232
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45838&attempt_id=c7a1709a-32d6-4c75-9425-cf23952d2c5c)

Attempted: cutecom

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/m8skpxmd2m816lp8hprp6gh8bjp999w0-cutecom-0.50.0
shrinking /nix/store/m8skpxmd2m816lp8hprp6gh8bjp999w0-cutecom-0.50.0/bin/cutecom
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/m8skpxmd2m816lp8hprp6gh8bjp999w0-cutecom-0.50.0/bin
patching script interpreter paths in /nix/store/m8skpxmd2m816lp8hprp6gh8bjp999w0-cutecom-0.50.0
checking for references to /build in /nix/store/m8skpxmd2m816lp8hprp6gh8bjp999w0-cutecom-0.50.0...
postPatchMkspecs
postPatchMkspecs
/nix/store/m8skpxmd2m816lp8hprp6gh8bjp999w0-cutecom-0.50.0
```
