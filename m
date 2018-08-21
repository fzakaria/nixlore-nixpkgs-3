From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lensfun: 0.3.2 -> 0.3.95
Date: Tue, 21 Aug 2018 04:14:08 +0000
Message-ID: <43754.c414544348@nixpkgs.nixlore.dev>
In-Reply-To: <43754@nixpkgs.nixlore.dev>
References: <43754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43754#issuecomment-414544348
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43754&attempt_id=d59df99c-3087-481d-b119-9c882a0c66c1)

Attempted: darktable

Partial log (click to expand)
```
shrinking /nix/store/kbr9w00j624dsxn050jcimqcqb4ka5ag-darktable-2.4.4/bin/.darktable-rs-identify-wrapped
shrinking /nix/store/kbr9w00j624dsxn050jcimqcqb4ka5ag-darktable-2.4.4/bin/.darktable-chart-wrapped
shrinking /nix/store/kbr9w00j624dsxn050jcimqcqb4ka5ag-darktable-2.4.4/bin/.darktable-cmstest-wrapped
shrinking /nix/store/kbr9w00j624dsxn050jcimqcqb4ka5ag-darktable-2.4.4/bin/.darktable-generate-cache-wrapped
shrinking /nix/store/kbr9w00j624dsxn050jcimqcqb4ka5ag-darktable-2.4.4/bin/.darktable-wrapped
gzipping man pages under /nix/store/kbr9w00j624dsxn050jcimqcqb4ka5ag-darktable-2.4.4/share/man/
strip is /nix/store/553rihc190vsyy8b22iqcq25a6489h8y-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kbr9w00j624dsxn050jcimqcqb4ka5ag-darktable-2.4.4/lib  /nix/store/kbr9w00j624dsxn050jcimqcqb4ka5ag-darktable-2.4.4/bin
patching script interpreter paths in /nix/store/kbr9w00j624dsxn050jcimqcqb4ka5ag-darktable-2.4.4
checking for references to /build in /nix/store/kbr9w00j624dsxn050jcimqcqb4ka5ag-darktable-2.4.4...
```
