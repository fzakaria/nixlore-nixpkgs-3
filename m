From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Rygel
Date: Sat, 08 Sep 2018 05:15:39 +0000
Message-ID: <45045.c419614001@nixpkgs.nixlore.dev>
In-Reply-To: <45045@nixpkgs.nixlore.dev>
References: <45045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45045#issuecomment-419614001
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45045&attempt_id=8d065992-0474-46e3-938e-a451f1f9792c)

Attempted: gnome3.rygel, gssdp, gupnp, gupnp-av, gupnp-dlna, gupnp-igd

Partial log (click to expand)
```
checking for references to /build in /nix/store/araxann0vdq7y8y54g3172rsp81mhq0h-rygel-0.36.2...
shrinking RPATHs of ELF executables and libraries in /nix/store/38ac6jwq2lwq4rwa62hlxz35514rxllk-rygel-0.36.2-dev
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/38ac6jwq2lwq4rwa62hlxz35514rxllk-rygel-0.36.2-dev/lib
patching script interpreter paths in /nix/store/38ac6jwq2lwq4rwa62hlxz35514rxllk-rygel-0.36.2-dev
checking for references to /build in /nix/store/38ac6jwq2lwq4rwa62hlxz35514rxllk-rygel-0.36.2-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/igws7sw33s2pv187pfzbl1ahv5z9dmbw-rygel-0.36.2-devdoc
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/igws7sw33s2pv187pfzbl1ahv5z9dmbw-rygel-0.36.2-devdoc
checking for references to /build in /nix/store/igws7sw33s2pv187pfzbl1ahv5z9dmbw-rygel-0.36.2-devdoc...
```
