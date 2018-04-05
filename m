From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openfst: 1.6.6 -> 1.6.7
Date: Thu, 05 Apr 2018 08:11:35 +0000
Message-ID: <38190.c378854954@nixpkgs.nixlore.dev>
In-Reply-To: <38190@nixpkgs.nixlore.dev>
References: <38190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38190#issuecomment-378854954
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38190&attempt_id=da330350-6bf6-42b1-9739-21a68bc45647)

Attempted: openfst

Partial log (click to expand)
```
shrinking /nix/store/38nl69xxg8n8qjv95bsmypfqd5jqhdl8-openfst-1.6.7/bin/fstcompose
shrinking /nix/store/38nl69xxg8n8qjv95bsmypfqd5jqhdl8-openfst-1.6.7/bin/fstdifference
shrinking /nix/store/38nl69xxg8n8qjv95bsmypfqd5jqhdl8-openfst-1.6.7/bin/fstrelabel
shrinking /nix/store/38nl69xxg8n8qjv95bsmypfqd5jqhdl8-openfst-1.6.7/lib/libfst.so.10.0.0
shrinking /nix/store/38nl69xxg8n8qjv95bsmypfqd5jqhdl8-openfst-1.6.7/lib/libfstscript.so.10.0.0
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/38nl69xxg8n8qjv95bsmypfqd5jqhdl8-openfst-1.6.7/lib  /nix/store/38nl69xxg8n8qjv95bsmypfqd5jqhdl8-openfst-1.6.7/bin
patching script interpreter paths in /nix/store/38nl69xxg8n8qjv95bsmypfqd5jqhdl8-openfst-1.6.7
checking for references to /tmp/nix-build-openfst-1.6.7.drv-0 in /nix/store/38nl69xxg8n8qjv95bsmypfqd5jqhdl8-openfst-1.6.7...
/nix/store/38nl69xxg8n8qjv95bsmypfqd5jqhdl8-openfst-1.6.7
```
