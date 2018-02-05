From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinyxml-2: 4.0.1 -> 6.0.0
Date: Mon, 05 Feb 2018 13:12:34 +0000
Message-ID: <33950.c363080543@nixpkgs.nixlore.dev>
In-Reply-To: <33950@nixpkgs.nixlore.dev>
References: <33950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33950#issuecomment-363080543
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.33950&attempt_id=2fb40923-6f7b-4d6c-911f-f1146698c7e7)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/p4gxi0cycfmksyd2fic4a1nbd073idkj-lgogdownloader-3.2
shrinking /nix/store/p4gxi0cycfmksyd2fic4a1nbd073idkj-lgogdownloader-3.2/bin/lgogdownloader
gzipping man pages under /nix/store/p4gxi0cycfmksyd2fic4a1nbd073idkj-lgogdownloader-3.2/share/man/
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/p4gxi0cycfmksyd2fic4a1nbd073idkj-lgogdownloader-3.2/bin 
patching script interpreter paths in /nix/store/p4gxi0cycfmksyd2fic4a1nbd073idkj-lgogdownloader-3.2
checking for references to /tmp/nix-build-lgogdownloader-3.2.drv-0 in /nix/store/p4gxi0cycfmksyd2fic4a1nbd073idkj-lgogdownloader-3.2...
/nix/store/d4xfwapkln8z5d4gpwwajrh4hvrq4p00-tinyxml-2.6.2
/nix/store/p4gxi0cycfmksyd2fic4a1nbd073idkj-lgogdownloader-3.2
```
