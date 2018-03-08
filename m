From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doit: 0.30.3 -> 0.31.0
Date: Thu, 08 Mar 2018 15:13:12 +0000
Message-ID: <36509.c371516424@nixpkgs.nixlore.dev>
In-Reply-To: <36509@nixpkgs.nixlore.dev>
References: <36509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36509#issuecomment-371516424
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36509&attempt_id=9b264027-5b82-4df2-9669-178f4b2793d2)

Partial log (click to expand)
```
Successfully installed doit-0.31.0
/tmp/nix-build-doit-0.31.0.drv-0/doit-0.31.0
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/y6r8fjncv9axs205hmi0vjv8rb2s4i6v-doit-0.31.0
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/y6r8fjncv9axs205hmi0vjv8rb2s4i6v-doit-0.31.0/lib  /nix/store/y6r8fjncv9axs205hmi0vjv8rb2s4i6v-doit-0.31.0/bin 
patching script interpreter paths in /nix/store/y6r8fjncv9axs205hmi0vjv8rb2s4i6v-doit-0.31.0
checking for references to /tmp/nix-build-doit-0.31.0.drv-0 in /nix/store/y6r8fjncv9axs205hmi0vjv8rb2s4i6v-doit-0.31.0...
wrapping `/nix/store/y6r8fjncv9axs205hmi0vjv8rb2s4i6v-doit-0.31.0/bin/doit'...
/nix/store/y6r8fjncv9axs205hmi0vjv8rb2s4i6v-doit-0.31.0
```
