From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cadvisor: 0.30.2 -> 0.31.0
Date: Tue, 25 Sep 2018 14:03:26 +0000
Message-ID: <47319.c424356123@nixpkgs.nixlore.dev>
In-Reply-To: <47319@nixpkgs.nixlore.dev>
References: <47319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47319#issuecomment-424356123
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47319&attempt_id=f694adc6-ab3a-4c25-bdaf-e84908fd78de)

Attempted: cadvisor

Partial log (click to expand)
```
github.com/google/cadvisor
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9isgyb35r45qn4mc7nvn75s45gyiv66d-cadvisor-0.31.0
shrinking /nix/store/9isgyb35r45qn4mc7nvn75s45gyiv66d-cadvisor-0.31.0/bin/cadvisor
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9isgyb35r45qn4mc7nvn75s45gyiv66d-cadvisor-0.31.0/bin
patching script interpreter paths in /nix/store/9isgyb35r45qn4mc7nvn75s45gyiv66d-cadvisor-0.31.0
checking for references to /build in /nix/store/9isgyb35r45qn4mc7nvn75s45gyiv66d-cadvisor-0.31.0...
/nix/store/9isgyb35r45qn4mc7nvn75s45gyiv66d-cadvisor-0.31.0
```
