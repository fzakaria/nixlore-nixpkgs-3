From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ace: 6.4.6 -> 6.4.7
Date: Sat, 17 Mar 2018 19:31:50 +0000
Message-ID: <37255.c373946631@nixpkgs.nixlore.dev>
In-Reply-To: <37255@nixpkgs.nixlore.dev>
References: <37255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37255#issuecomment-373946631
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37255&attempt_id=dab337e9-6696-418d-bf1d-b1f65b394fee)

Attempted: ace

Partial log (click to expand)
```
shrinking /nix/store/l2wdk2hk7xr28qc76xdmsnsjlialsrw3-ace-6.4.7/lib/libACE_Compression.so.6.4.7
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/l2wdk2hk7xr28qc76xdmsnsjlialsrw3-ace-6.4.7/lib  /nix/store/l2wdk2hk7xr28qc76xdmsnsjlialsrw3-ace-6.4.7/bin
patching script interpreter paths in /nix/store/l2wdk2hk7xr28qc76xdmsnsjlialsrw3-ace-6.4.7
/nix/store/l2wdk2hk7xr28qc76xdmsnsjlialsrw3-ace-6.4.7/share/ace/bin/depgen.pl: interpreter directive changed from " /usr/bin/perl" to "/nix/store/ggb7k5x9855j10dz99467djx4rplg32b-perl-5.24.3/bin/perl"
/nix/store/l2wdk2hk7xr28qc76xdmsnsjlialsrw3-ace-6.4.7/share/ace/bin/mwc.pl: interpreter directive changed from " /usr/bin/perl" to "/nix/store/ggb7k5x9855j10dz99467djx4rplg32b-perl-5.24.3/bin/perl"
/nix/store/l2wdk2hk7xr28qc76xdmsnsjlialsrw3-ace-6.4.7/share/ace/bin/mpc.pl: interpreter directive changed from " /usr/bin/perl" to "/nix/store/ggb7k5x9855j10dz99467djx4rplg32b-perl-5.24.3/bin/perl"
/nix/store/l2wdk2hk7xr28qc76xdmsnsjlialsrw3-ace-6.4.7/share/ace/bin/add_rel_link.sh: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/l2wdk2hk7xr28qc76xdmsnsjlialsrw3-ace-6.4.7...
/nix/store/l2wdk2hk7xr28qc76xdmsnsjlialsrw3-ace-6.4.7
```
