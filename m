From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lsof: 4.91 -> 4.93.2
Date: Fri, 30 Aug 2019 04:27:42 +0000
Message-ID: <67658.c526450743@nixpkgs.nixlore.dev>
In-Reply-To: <67658@nixpkgs.nixlore.dev>
References: <67658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67658#issuecomment-526450743
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

``Darwin``:

``
applying patch /nix/store/z8ldknl7n2511d2qixxgxgga0x8iq52y-no-build-info.patch
patching file usage.c
applying patch /nix/store/9ci7i9agyhbmdkvxcjk5xzjsycjg5cc0-darwin-dfile.patch
patching file dialects/darwin/libproc/dfile.c
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file dialects/darwin/libproc/dfile.c.rej
builder for '/nix/store/a73fs4k8hx0rm9i6nz21z4mryyc9mnr7-lsof-4.93.2.drv' failed with exit code 1
error: build of '/nix/store/a73fs4k8hx0rm9i6nz21z4mryyc9mnr7-lsof-4.93.2.drv' failed
``
