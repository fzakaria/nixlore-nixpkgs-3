From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update fontconfig and freetype
Date: Wed, 07 Mar 2018 00:19:39 +0000
Message-ID: <36371.c370977153@nixpkgs.nixlore.dev>
In-Reply-To: <36371@nixpkgs.nixlore.dev>
References: <36371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36371#issuecomment-370977153
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36371&attempt_id=401f21a7-49c3-4608-90aa-57434641fa33)

Partial log (click to expand)
```
strip is /nix/store/ki5nz16mh8h8qngsxi6wfr38ifzi064i-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/2qjckflj6hbnvnsrss4hsmsyj9nfnc60-fontconfig-2.12.6-lib/lib 
patching script interpreter paths in /nix/store/2qjckflj6hbnvnsrss4hsmsyj9nfnc60-fontconfig-2.12.6-lib
checking for references to /tmp/nix-build-fontconfig-2.12.6.drv-0 in /nix/store/2qjckflj6hbnvnsrss4hsmsyj9nfnc60-fontconfig-2.12.6-lib...
shrinking RPATHs of ELF executables and libraries in /nix/store/1qfq55n6mfphl6q7px1m5frm1s4x5nwc-fontconfig-2.12.6
strip is /nix/store/ki5nz16mh8h8qngsxi6wfr38ifzi064i-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/1qfq55n6mfphl6q7px1m5frm1s4x5nwc-fontconfig-2.12.6
checking for references to /tmp/nix-build-fontconfig-2.12.6.drv-0 in /nix/store/1qfq55n6mfphl6q7px1m5frm1s4x5nwc-fontconfig-2.12.6...
/nix/store/3hl5a1z7gbzz2k9wyypn8alzs1gpjjjx-fontconfig-2.12.6-bin
/nix/store/pxqjnlhr35hgwcs0hszblb466svxrxif-freetype-2.9
```
