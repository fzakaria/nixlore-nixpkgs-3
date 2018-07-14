From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rebar3: 3.4.3 -> 3.6.1
Date: Sat, 14 Jul 2018 19:07:22 +0000
Message-ID: <43430.c405043542@nixpkgs.nixlore.dev>
In-Reply-To: <43430@nixpkgs.nixlore.dev>
References: <43430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43430#issuecomment-405043542
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43430&attempt_id=894e3d29-e547-4d39-a569-ceb3b2df688b)

Attempted: rebar3, hex2nix

Partial log (click to expand)
```
mkdir -p ""/nix/store/ri2ibnrpjsxcf3qm1gsdpahkvgkqk9ql-hex2nix-0.0.6-a31eadd7/bin""
cp "/tmp/nix-build-hex2nix-0.0.6-a31eadd7.drv-0/source/_build/default/bin/hex2nix" ""/nix/store/ri2ibnrpjsxcf3qm1gsdpahkvgkqk9ql-hex2nix-0.0.6-a31eadd7/bin""
chmod a+x ""/nix/store/ri2ibnrpjsxcf3qm1gsdpahkvgkqk9ql-hex2nix-0.0.6-a31eadd7/bin"/hex2nix"
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ri2ibnrpjsxcf3qm1gsdpahkvgkqk9ql-hex2nix-0.0.6-a31eadd7
patching script interpreter paths in /nix/store/ri2ibnrpjsxcf3qm1gsdpahkvgkqk9ql-hex2nix-0.0.6-a31eadd7
/nix/store/ri2ibnrpjsxcf3qm1gsdpahkvgkqk9ql-hex2nix-0.0.6-a31eadd7/bin/hex2nix: interpreter directive changed from "/usr/bin/env escript" to "/nix/store/wvmgi7wch5l1j0382hf55bdsx3916z9l-erlang-19.3.6.6/bin/escript"
checking for references to /tmp/nix-build-hex2nix-0.0.6-a31eadd7.drv-0 in /nix/store/ri2ibnrpjsxcf3qm1gsdpahkvgkqk9ql-hex2nix-0.0.6-a31eadd7...
/nix/store/b3y98sxs05vkkk7mz6vlqfw4i1pk4r43-rebar3-3.6.1
/nix/store/ri2ibnrpjsxcf3qm1gsdpahkvgkqk9ql-hex2nix-0.0.6-a31eadd7
```
