From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpdf: Don't try to wrap xpdf binary on Darwin if it wasn't requested (enableGUI = false)
Date: Mon, 26 Mar 2018 22:13:12 +0000
Message-ID: <37637.c376329135@nixpkgs.nixlore.dev>
In-Reply-To: <37637@nixpkgs.nixlore.dev>
References: <37637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37637#issuecomment-376329135
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37637&attempt_id=98a10ab2-232a-470f-9420-fd99ebcad25d)

Attempted: xpdf

Partial log (click to expand)
```
these paths will be fetched (1.58 MiB download, 17.35 MiB unpacked):
  /nix/store/myaz9nlr161h2mxzra773knav6078a1r-xpdf-4.00
copying path '/nix/store/myaz9nlr161h2mxzra773knav6078a1r-xpdf-4.00' from 'https://cache.nixos.org'...
/nix/store/myaz9nlr161h2mxzra773knav6078a1r-xpdf-4.00
```
