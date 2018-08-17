From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs-slim-10_x: 10.7.0 -> 10.9.0
Date: Fri, 17 Aug 2018 03:05:59 +0000
Message-ID: <45172.c413744615@nixpkgs.nixlore.dev>
In-Reply-To: <45172@nixpkgs.nixlore.dev>
References: <45172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45172#issuecomment-413744615
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45172&attempt_id=2f0a0e10-10f9-4b34-851b-2f412c974b36)

Attempted: nodejs-slim-10_x

Partial log (click to expand)
```
patching file tools/gyp/pylib/gyp/xcode_emulation.py
Hunk #3 succeeded at 660 (offset 1 line).
Hunk #4 succeeded at 916 with fuzz 2 (offset 1 line).
Hunk #5 succeeded at 1695 (offset 4 lines).
applying patch /nix/store/8cl88hp7b6li64byy5k6rma38qplnw6l-no-xcodebuild.patch
patching file deps/npm/node_modules/node-gyp/gyp/pylib/gyp/xcode_emulation.py
Hunk #1 FAILED at 1251.
1 out of 1 hunk FAILED -- saving rejects to file deps/npm/node_modules/node-gyp/gyp/pylib/gyp/xcode_emulation.py.rej
builder for '/nix/store/wfcxiv2sl52hs0jq13c33wmpamx8sk2c-nodejs-slim-10.9.0.drv' failed with exit code 1
error: build of '/nix/store/wfcxiv2sl52hs0jq13c33wmpamx8sk2c-nodejs-slim-10.9.0.drv' failed
```
