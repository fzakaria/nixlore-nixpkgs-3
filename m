From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpdf: Don't try to wrap xpdf binary on Darwin if it wasn't requested (enableGUI = false)
Date: Mon, 26 Mar 2018 22:13:20 +0000
Message-ID: <37637.c376329166@nixpkgs.nixlore.dev>
In-Reply-To: <37637@nixpkgs.nixlore.dev>
References: <37637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37637#issuecomment-376329166
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37637&attempt_id=4b0f0f2f-6153-412b-8cb7-09dd9bb72645)

Attempted: xpdf

Partial log (click to expand)
```
these paths will be fetched (1.53 MiB download, 17.73 MiB unpacked):
  /nix/store/fxqgn9y3mx6d5pqb20y3di0wd3n95760-xpdf-4.00
copying path '/nix/store/fxqgn9y3mx6d5pqb20y3di0wd3n95760-xpdf-4.00' from 'https://cache.nixos.org'...
/nix/store/fxqgn9y3mx6d5pqb20y3di0wd3n95760-xpdf-4.00
```
