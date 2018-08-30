From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: Re-add reverted Nix 2 syntax features
Date: Thu, 30 Aug 2018 16:42:21 +0000
Message-ID: <37693.c417386327@nixpkgs.nixlore.dev>
In-Reply-To: <37693@nixpkgs.nixlore.dev>
References: <37693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37693#issuecomment-417386327
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37693&attempt_id=9aa447c9-9ec4-42d9-b70a-24e0b8d2b9aa)

Attempted: gmic

Partial log (click to expand)
```
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/906n295d8vdqv376s8vy9a5s271n6mvq-gmic-2.2.2-man
checking for references to /build in /nix/store/906n295d8vdqv376s8vy9a5s271n6mvq-gmic-2.2.2-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/j2ym07zfp6810lm8znbn1fnspcyzvnrq-gmic-2.2.2-gimpPlugin
shrinking /nix/store/j2ym07zfp6810lm8znbn1fnspcyzvnrq-gmic-2.2.2-gimpPlugin/lib/gimp/2.0/plug-ins/gmic_gimp_gtk
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/j2ym07zfp6810lm8znbn1fnspcyzvnrq-gmic-2.2.2-gimpPlugin/lib
patching script interpreter paths in /nix/store/j2ym07zfp6810lm8znbn1fnspcyzvnrq-gmic-2.2.2-gimpPlugin
checking for references to /build in /nix/store/j2ym07zfp6810lm8znbn1fnspcyzvnrq-gmic-2.2.2-gimpPlugin...
/nix/store/ifa9hf56i3fllmk290a5nxhpmj0z9vd6-gmic-2.2.2
```
