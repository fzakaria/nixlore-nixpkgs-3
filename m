From: "mroi" <mroi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] podofo: fix library linkage on Darwin
Date: Tue, 25 Sep 2018 08:21:27 +0000
Message-ID: <47214.c424250381@nixpkgs.nixlore.dev>
In-Reply-To: <47214@nixpkgs.nixlore.dev>
References: <47214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47214#issuecomment-424250381
X-GitHub-Login: mroi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fact is that the current `podofo` package from the Hydra cache does not work on my macOS (18A389). Running the tools fail with this message:

```
dyld: Library not loaded: libpodofo.0.9.6.dylib
  Referenced from: /nix/store/gakcb85280a3d42v6j6qvz1p75bj42h5-podofo-0.9.6/bin/podofobox
  Reason: image not found
Abort trap: 6
```
