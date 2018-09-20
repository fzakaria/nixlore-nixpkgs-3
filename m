From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proj: 4.9.3 -> 5.2.0
Date: Thu, 20 Sep 2018 13:18:09 +0000
Message-ID: <46971.c423179609@nixpkgs.nixlore.dev>
In-Reply-To: <46971@nixpkgs.nixlore.dev>
References: <46971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46971#issuecomment-423179609
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46971&attempt_id=d0559bca-2c51-498a-8197-9f6af4758673)

Attempted: proj

Partial log (click to expand)
```
shrinking /nix/store/k8qpfhz3dqli13kfgv8j4y6in8d8nkfd-proj-5.2.0/bin/gie
shrinking /nix/store/k8qpfhz3dqli13kfgv8j4y6in8d8nkfd-proj-5.2.0/bin/nad2bin
shrinking /nix/store/k8qpfhz3dqli13kfgv8j4y6in8d8nkfd-proj-5.2.0/bin/geod
shrinking /nix/store/k8qpfhz3dqli13kfgv8j4y6in8d8nkfd-proj-5.2.0/bin/cct
shrinking /nix/store/k8qpfhz3dqli13kfgv8j4y6in8d8nkfd-proj-5.2.0/bin/proj
gzipping man pages under /nix/store/k8qpfhz3dqli13kfgv8j4y6in8d8nkfd-proj-5.2.0/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/k8qpfhz3dqli13kfgv8j4y6in8d8nkfd-proj-5.2.0/lib  /nix/store/k8qpfhz3dqli13kfgv8j4y6in8d8nkfd-proj-5.2.0/bin
patching script interpreter paths in /nix/store/k8qpfhz3dqli13kfgv8j4y6in8d8nkfd-proj-5.2.0
checking for references to /build in /nix/store/k8qpfhz3dqli13kfgv8j4y6in8d8nkfd-proj-5.2.0...
```
