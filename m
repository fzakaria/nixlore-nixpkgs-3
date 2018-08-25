From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] futhark: init at 0.6.2
Date: Sat, 25 Aug 2018 14:11:52 +0000
Message-ID: <43865.c415971950@nixpkgs.nixlore.dev>
In-Reply-To: <43865@nixpkgs.nixlore.dev>
References: <43865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43865#issuecomment-415971950
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43865&attempt_id=450444a8-7a3a-4a58-9be4-ef25c89f0328)

Attempted: futhark

Partial log (click to expand)
```
shrinking /nix/store/rp6s3l8f5nhd96cndw1yix6hvdqcxyyw-futhark-0.6.2/bin/futhark-dataset
shrinking /nix/store/rp6s3l8f5nhd96cndw1yix6hvdqcxyyw-futhark-0.6.2/bin/.futhark-c-wrapped
shrinking /nix/store/rp6s3l8f5nhd96cndw1yix6hvdqcxyyw-futhark-0.6.2/bin/futhark-py
shrinking /nix/store/rp6s3l8f5nhd96cndw1yix6hvdqcxyyw-futhark-0.6.2/bin/futhark-doc
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rp6s3l8f5nhd96cndw1yix6hvdqcxyyw-futhark-0.6.2/lib  /nix/store/rp6s3l8f5nhd96cndw1yix6hvdqcxyyw-futhark-0.6.2/bin
patching script interpreter paths in /nix/store/rp6s3l8f5nhd96cndw1yix6hvdqcxyyw-futhark-0.6.2
checking for references to /build in /nix/store/rp6s3l8f5nhd96cndw1yix6hvdqcxyyw-futhark-0.6.2...
wrong ELF type
/nix/store/rp6s3l8f5nhd96cndw1yix6hvdqcxyyw-futhark-0.6.2
```
