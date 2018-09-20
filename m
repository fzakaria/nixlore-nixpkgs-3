From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.sbv: fix location of z3 executable
Date: Thu, 20 Sep 2018 11:07:15 +0000
Message-ID: <46956.c423143169@nixpkgs.nixlore.dev>
In-Reply-To: <46956@nixpkgs.nixlore.dev>
References: <46956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46956#issuecomment-423143169
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46956&attempt_id=ae721985-cd9b-4355-bc61-a25cb9b15dbd)

Attempted: haskellPackages.sbv

Partial log (click to expand)
```
wrong ELF type
shrinking RPATHs of ELF executables and libraries in /nix/store/3yyjrgzpaaphxvdi4jckknplxc3s06bf-sbv-7.10-data
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/3yyjrgzpaaphxvdi4jckknplxc3s06bf-sbv-7.10-data
checking for references to /build in /nix/store/3yyjrgzpaaphxvdi4jckknplxc3s06bf-sbv-7.10-data...
shrinking RPATHs of ELF executables and libraries in /nix/store/2b9wlhg53v5ccjzghd8b42anjqylj5rv-sbv-7.10-doc
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/2b9wlhg53v5ccjzghd8b42anjqylj5rv-sbv-7.10-doc
checking for references to /build in /nix/store/2b9wlhg53v5ccjzghd8b42anjqylj5rv-sbv-7.10-doc...
/nix/store/vyci69b0h8pfq89nmh4fzy6ysh23pknl-sbv-7.10
```
