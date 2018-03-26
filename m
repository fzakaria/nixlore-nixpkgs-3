From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpdf: Don't try to wrap xpdf binary on Darwin if it wasn't requested (enableGUI = false)
Date: Mon, 26 Mar 2018 22:13:05 +0000
Message-ID: <37637.c376329099@nixpkgs.nixlore.dev>
In-Reply-To: <37637@nixpkgs.nixlore.dev>
References: <37637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37637#issuecomment-376329099
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37637&attempt_id=c45f98b2-3f68-44cd-a3bf-c4e38ca538e5)

Attempted: xpdf

Partial log (click to expand)
```
these paths will be fetched (1.52 MiB download, 15.75 MiB unpacked):
  /nix/store/ja766lgasw8kfc2p24m7a22rgjgf7hjr-xpdf-4.00
copying path '/nix/store/ja766lgasw8kfc2p24m7a22rgjgf7hjr-xpdf-4.00' from 'https://cache.nixos.org'...
/nix/store/ja766lgasw8kfc2p24m7a22rgjgf7hjr-xpdf-4.00
```
